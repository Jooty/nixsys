{ pkgs, inputs, homeModules, home-manager, desktopModule, profile }: let
  TEST_MEMORY_MEGABYTES = 6144;
  TEST_CORES = 4;
  SETTLE_SECONDS = 45;
  SHOT_COUNT = 3;
in
pkgs.testers.runNixOSTest {
  name = "bar-c-${profile}";
  node.specialArgs = { inherit inputs profile homeModules; };
  nodes.machine = {
    imports = [ home-manager.nixosModules.home-manager desktopModule ../mockups ];
    virtualisation = {
      memorySize = TEST_MEMORY_MEGABYTES;
      cores = TEST_CORES;
      resolution = { x = 1920; y = 1080; };
      qemu.options = [ "-global virtio-gpu-pci.xres=1920" "-global virtio-gpu-pci.yres=1080" ];
    };
  };
  testScript = ''
    machine.start()
    machine.wait_for_unit("multi-user.target")
    machine.wait_until_succeeds("pgrep -u makima plasmashell", timeout=300)
    for index in range(${toString SHOT_COUNT}):
        machine.sleep(${toString SETTLE_SECONDS})
        machine.screenshot(f"dot1-C-{index}")
    print(machine.execute("journalctl --no-pager -b | grep -iE 'plasma-manager|plasmashell|apply_plasma' | tail -60")[1])
    print(machine.execute("grep -E '^plugin=' /home/makima/.config/plasma-org.kde.plasma.desktop-appletsrc")[1])
  '';
}
