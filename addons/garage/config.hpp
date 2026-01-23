class A3OVG_CONFIG_CLASS_BASE {
    class Garage {
        className = QADDON;

        class Resupply {
            class VanillaConsumption {
                DOUBLES(PREFIX,ammo) = 0.1;     // 10% of ammo per resupply
                DOUBLES(PREFIX,fuel) = 0.05;    // 5% of fuel per resupply
                DOUBLES(PREFIX,repair) = 0.025; // 2.5% of repair cost per resupply
            };
        };
    };
};
