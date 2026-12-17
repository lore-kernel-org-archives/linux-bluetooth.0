Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540303;
	b=bomzuKVL8vDZ1CHt3uCKfg4ucrjuwNV6+0KK6Fs8xa7ziVM7y34uDhrtTKjUNTyhljnh
	 WUtZEGM888I4NXmX38TnaBVD79F3jesawb2yI0t2Rs6OhlVlzA+twsonI4nrJa4Xz25NL
	 V+xDWCnKh5/XZJGaG6LZpBwOxjLwN18zc6RLOfo+v9Rx7PRARvLueuyNtINE60X1Ly4ly
	 qjaAJgcAqYJH9JxPPCrx/H08GzHGT3f5UXpyE8I75zy3FPjrWwmTrdyqDeTKIYnKU5HtV
	 LCWHAlJKeiw8xMrhB8QNGlC1xz/fD645NMkPaBx0+28jefF31/LylcL+86YklcaUbiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3wjq5J1TH17l1gEL/R+2Isd/VS9R53Wco4rNCULPuqg=;
	b=rRFIj/9YPyKlWON+nPAC66UkONxBZMcPyzt3G+btM2GmW9xOIy/XDzlGkdGrwZsCHDTJ
	 bzqNeK7C3lhsFzvgiAVwFfOCEElSphZpkK/241zBNeNOapkb59kjsFgibgyaqLG4NRfTw
	 cqD9+EkIdG6YB09Z+A4VNiFShi6n9fiCktHElea7fSfqvWPOdvMENb8Pt99fOHk0oh4Yz
	 +PSUrDxMZ3wxMFhKjG+6I8o2KiEI6aRvheHlvgwegy/ke/3MixzBEvTUWsV8n0U+DtvWc
	 8FWyowdsRONsjZzYQLIJum9h24Ni4hB7uoMPDPsYYiBFvMKh5el5lZlhMrQ6VbEqchQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/9w9TBY";
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2358606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 20:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2358606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/9w9TBY
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso818240e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 12:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540302; x=1798145102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3wjq5J1TH17l1gEL/R+2Isd/VS9R53Wco4rNCULPuqg=;
        b=p/9w9TBYUWF1DL0yNFcq8Z8h8guLQirl1MJT20WUhCQP6W8ePfjfyM487S16Xsx+kL
         ubIdaHyg8Y51/Kf/aCb+GioQJUUFHjgRaRJD8HXY7/pNoanZBFa/Gg+r1aA1fG1yri+b
         MBsMoQSoqZcZZX0nUozfQLLcMYaWSPhbDYE6ZL3AF2n30C72NvqNG7gpG0x+8Ombu4kM
         dXh4scsuv3wMihqUWjX34I5zyvvL3d6R6ZymJpp5Jw62JhlmCCoXtGFz1N0M/U+5DeU1
         JXJ+/Qb0ULDdVLBomfMGzEqR8zQpA38ntZZ/viGpa721+kcPslsRnMuO7tfaQskuke6z
         i00w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540302; x=1798145102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3wjq5J1TH17l1gEL/R+2Isd/VS9R53Wco4rNCULPuqg=;
        b=pq5LADsgxykBvcbMX1gLhqRlOi9N4dDRaE/sxoy4hb82+iOfUbCshMfUwY4RmWJNH6
         qIHQ7bOnFAhwVM3WpDBDo2oZCgdvm83OwtM03ADveciMlINnKzsbTHabmAj+f3rsKbcl
         1B2Bt2bDcQBb9QYb5T9392N4dzugV4bbxAt/qhvGu8HJJ7dylG9elsUlFiaS6+K2AWT7
         FhQgpcZas8ud8NM95OTQWOfu9WiPAz81fbY3VpdMHlezBqDCFXXvsvg6ZVqNrRdjCfZa
         s6VmqsleRZH9j0EN/9hX1+rcyfS/Vm1mzveLdRx9/y5LpVVw8b0B1gK3Y6LDKm48ZWmy
         h4eg==
X-Gm-Message-State: AB4q+uGi49COmvylrAThZA8hxmFqVbN4PX1tpzCAOYJSqywWUF31i0mP
	i6hUZ+HdWW7XtoH3OrPaJHYq5TsqbE7Amw/+eUcVBRHZOyEnuaSrmw2W/YEWXb6L8Cg=
X-Gm-Gg: AZFdTZfK8Hs5+45l1GN3T/bx8iENQMzX+5MzOU1ny7sXD0NbVb14xUkP8n/eacX1hcT
	8kSEB50zCxT63JlNxxsTdm+TcCPOQwTUxDx0gosIDlpWRQRJNPbwhRIoilWrGVFx42iqpRmosD3
	2n+AYSuFzF46JJGZGpvdPEmbKp6tGUUry+uzk4l/6PXC0K0kwRCgRKmScd1epOpXfccFy4kggbP
	V+30L7zSlEaR9azQGmLV+87SqEgnb6K8bZp+Wwnx1hKCk1JHdfnVXGDVY4UyuddS078Rvdnd0Gj
	5oRDUgs1zYuDuumGNM36srE6psAU+ke62evJ1ywm0wfU22YKZtEgbR9o5C6knRy7GbABqPLDnDL
	EDgmDEWLWB3N/ivB1ij0AMT2wQCK9d3/zO486zgTIltcwtxN10UNs5wwZ+xVOimpD1y89minCUg
	41A6u7KrpyKflkC1vE+YPrgRcZaeNQ7kw7HsNPcA4ib+XDc7SszxRLp7mz4O3qu3g9Y4nakqybQ
	HYvq5gUbIxAanf+25uEw/rmcwBMdsoWGxgdyLq47kcW/wf7nqMbj54In4hehRXzzkt5VyVCxwlS
	rPthh9peFOZ9UUUCWerANZyic9VKUIsy4fsP+ROTocgc/Y98l6QSe7pOi8ktzZz9pS/gVVQQ2eS
	y5c+RV3ajzP/MdG7H1j/Lk4lU1GCfMC3YzhCdpVkWhrJgW0E/4A7Ob9EUYs7fBBftul/HepL4pm
	ZH
X-Received: by 2002:a05:6123:4205:10b0:5f0:2b3a:3882 with SMTP id 71dfb90a1353d-5f1b84e7719mr1418738e0c.3.1797540301272;
        Thu, 17 Dec 2026 12:45:01 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b3d7114fsm1671367e0c.3.2026.12.17.12.45.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:45:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v5 3/3] Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery
Date: Thu, 17 Dec 2026 15:44:51 -0500
Message-ID: <20261217204451.1120604-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217204451.1120604-1-luiz.dentz@gmail.com>
References: <20261217204451.1120604-1-luiz.dentz@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Use task-local KUnit stubs for firmware, registers and PCI resets.
Observe work dispatch separately and run the actual reset worker
synchronously with its own PCI reference. Use a fixture-owned queue
and managed cleanup so tests do not depend on driver registration.

Exercise firmware parsing, mailbox handoff, handshake timeouts and
reset fallback. Inject split requests and WiFi preemption during
setup and suspend. Document the simulated controller and the limits
of testing without hardware.

Run the suite with:

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
    --kunitconfig=drivers/bluetooth/tests

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v5:
- Focus the suite on TOP and WiFi coordination (32 cases). Exercise
  the existing PCI reset worker and the single-use reprobe handoff.
- Include split notifications, cancellation, late ROM reposts and
  restoration of a pending GP1. Document the narrower fixture.

Changes in v4:
- Add ten cases for delayed exception delivery, resume with a queued
  vendor reset, latched interrupts, split mailbox delivery and failed
  firmware retry. Inject causes at the interrupt mask write.

Changes in v3:
- Add 11 tests for setup contention, rejected recovery, failed resume,
  post-TOP accounting, variant selection, shared interrupt masking,
  split message expiry and suspend during mailbox handoff.

Changes in v2:
- Give tests a fixture-owned queue and managed cleanup for partial init.
- Add 13 cases for reset ownership, lock ordering, removal, late ROM RX,
  D3 failures, masked mailbox requests and PLDR-only sysfs behavior.

v4: https://lore.kernel.org/linux-bluetooth/20261217173421.918633-1-luiz.dentz@gmail.com/
v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 .../device_drivers/bluetooth/btintel_pcie.rst |  39 +
 .../device_drivers/bluetooth/index.rst        |   9 +
 .../networking/device_drivers/index.rst       |   1 +
 MAINTAINERS                                   |   1 +
 drivers/bluetooth/Kconfig                     |  12 +
 drivers/bluetooth/btintel.c                   |   6 +
 drivers/bluetooth/btintel_pcie.c              |  16 +-
 drivers/bluetooth/btintel_pcie.h              |  18 +-
 drivers/bluetooth/tests/.kunitconfig          |   8 +
 drivers/bluetooth/tests/btintel_pcie_kunit.c  | 743 ++++++++++++++++++
 10 files changed, 848 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
 create mode 100644 Documentation/networking/device_drivers/bluetooth/index.rst
 create mode 100644 drivers/bluetooth/tests/.kunitconfig
 create mode 100644 drivers/bluetooth/tests/btintel_pcie_kunit.c

diff --git a/Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst b/Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
new file mode 100644
index 000000000000..903d11a3ad3b
--- /dev/null
+++ b/Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
@@ -0,0 +1,39 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+Testing the Intel Bluetooth PCIe driver with KUnit
+==================================================
+
+The ``btintel_pcie_reset`` suite tests how the driver recovers from
+controller errors and coordinates resets with WiFi. QEMU boots the test
+kernel. The kernel supplies the simulated controller state, so QEMU needs
+neither an Intel PCIe device model nor a physical Bluetooth controller.
+
+From the kernel source root, run::
+
+  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
+    --kunitconfig=drivers/bluetooth/tests
+
+The configuration builds the driver and tests into the kernel.
+``CONFIG_BT_INTEL_PCIE_KUNIT_TEST`` lets ``btintel_pcie.c`` include
+``drivers/bluetooth/tests/btintel_pcie_kunit.c`` so the tests can call
+private driver functions without exporting them.
+
+What the fixture models
+-----------------------
+
+Each case gets synthetic HCI and PCI devices and a register bank. KUnit
+static stubs redirect MMIO, firmware download, the Intel soft reset and
+the two hardware reset operations. The simulated doorbell can deliver a
+second mailbox word or an unrelated notification. The real driver waits
+for GP1 and checks boot stage zero, including both timeout paths.
+
+Static stubs are local to the test task. A fixture workqueue observes
+dispatch and releases the queued PCI reference. Tests invoke the real
+worker synchronously with another reference so hardware operations stay
+in the task with the stubs. Managed cleanup drains the queue before
+freeing the devices.
+
+The tests do not perform PCI reprobe, ACPI calls or real interrupt and
+DMA delivery. Validate those paths, WiFi coexistence and suspend timing
+on hardware. Future suites can reuse the fixture for transport rings,
+firmware parsing, coredumps and power management.
diff --git a/Documentation/networking/device_drivers/bluetooth/index.rst b/Documentation/networking/device_drivers/bluetooth/index.rst
new file mode 100644
index 000000000000..dcea5fae4e92
--- /dev/null
+++ b/Documentation/networking/device_drivers/bluetooth/index.rst
@@ -0,0 +1,9 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+Bluetooth Device Drivers
+========================
+
+.. toctree::
+   :maxdepth: 2
+
+   btintel_pcie
diff --git a/Documentation/networking/device_drivers/index.rst b/Documentation/networking/device_drivers/index.rst
index 1f54f01d24be..2574af6aa825 100644
--- a/Documentation/networking/device_drivers/index.rst
+++ b/Documentation/networking/device_drivers/index.rst
@@ -9,6 +9,7 @@ Contents:
    :maxdepth: 2
 
    atm/index
+   bluetooth/index
    can/index
    cellular/index
    ethernet/index
diff --git a/MAINTAINERS b/MAINTAINERS
index 09713dc4c6a7..7de247755aa6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4880,6 +4880,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git
 F:	Documentation/ABI/testing/sysfs-bus-pci-drivers-btintel_pcie
 F:	Documentation/devicetree/bindings/net/bluetooth/
+F:	Documentation/networking/device_drivers/bluetooth/
 F:	drivers/bluetooth/
 
 BLUETOOTH SUBSYSTEM
diff --git a/drivers/bluetooth/Kconfig b/drivers/bluetooth/Kconfig
index b18482b5677f..a8b27a7a4b67 100644
--- a/drivers/bluetooth/Kconfig
+++ b/drivers/bluetooth/Kconfig
@@ -486,4 +486,16 @@ config BT_INTEL_PCIE
 
 	  Say Y here to compiler support for Intel Bluetooth PCIe device into
 	  the kernel or say M to compile it as module (btintel_pcie)
+
+config BT_INTEL_PCIE_KUNIT_TEST
+	bool "KUnit tests for Intel Bluetooth PCIe" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && BT_INTEL_PCIE=y
+	default KUNIT_ALL_TESTS
+	help
+	  Run KUnit tests for the Intel Bluetooth PCIe driver without a
+	  physical controller. Tests cover firmware handling, mailbox
+	  messages, reset recovery and power management. Run with:
+
+	  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
+	    --kunitconfig=drivers/bluetooth/tests
 endmenu
diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index fc147773c201..f642cbe928e3 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -19,6 +19,9 @@
 #include <net/bluetooth/hci_core.h>
 
 #include "btintel.h"
+#if IS_ENABLED(CONFIG_BT_INTEL_PCIE_KUNIT_TEST)
+#include <kunit/static_stub.h>
+#endif
 
 #define VERSION "0.1"
 
@@ -1039,6 +1042,9 @@ int btintel_send_intel_reset(struct hci_dev *hdev, u32 boot_param)
 	struct intel_reset params = { 0x00, 0x01, 0x00, 0x01, 0x00000000 };
 	struct sk_buff *skb;
 
+#if IS_ENABLED(CONFIG_BT_INTEL_PCIE_KUNIT_TEST)
+	KUNIT_STATIC_STUB_REDIRECT(btintel_send_intel_reset, hdev, boot_param);
+#endif
 	params.boot_param = cpu_to_le32(boot_param);
 
 	skb = __hci_cmd_sync(hdev, BTINTEL_HCI_OP_RESET, sizeof(params), &params,
diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 92472eee7417..eeac5377b9a4 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -4823,6 +4823,8 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 	struct sk_buff *skb;
 	int err;
 
+	btintel_test_redirect(btintel_pcie_setup_internal, hdev,
+			      fips_crc_failed);
 	*fips_crc_failed = false;
 
 	BT_DBG("%s", hdev->name);
@@ -5410,6 +5412,7 @@ static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 	};
 	struct pci_dev *tmp = NULL;
 
+	btintel_test_redirect(btintel_pcie_perform_pldr, data);
 	bus = pdev->bus;
 	if (!bus)
 		return -ENODEV;
@@ -5522,6 +5525,7 @@ static int btintel_pcie_retry_flr(struct btintel_pcie_data *data)
 {
 	int err, i = 0;
 
+	btintel_test_redirect(btintel_pcie_retry_flr, data);
 	while ((err = btintel_pcie_perform_flr(data)) == -EAGAIN &&
 	       !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
 	       i++ < BTINTEL_PCIE_RESET_BUSY_RETRIES)
@@ -5632,6 +5636,12 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	pci_unlock_rescan_remove();
 }
 
+static bool btintel_pcie_dispatch(struct btintel_pcie_data *data)
+{
+	btintel_test_redirect(btintel_pcie_dispatch, data);
+	return queue_work(btintel_pcie_reset_wq, &data->reset_work);
+}
+
 /* Schedule a device reset of the requested type.
  *
  * BTINTEL_PCIE_RECOVERY_IN_PROGRESS serializes all reset requesters
@@ -5660,7 +5670,7 @@ static void btintel_pcie_queue_reset(struct btintel_pcie_data *data,
 	data->reset_type = type;
 
 	pci_dev_get(data->pdev);
-	if (!queue_work(btintel_pcie_reset_wq, &data->reset_work)) {
+	if (!btintel_pcie_dispatch(data)) {
 		pci_dev_put(data->pdev);
 		clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
 	}
@@ -6640,3 +6650,7 @@ MODULE_AUTHOR("Tedd Ho-Jeong An <tedd.an@intel.com>");
 MODULE_DESCRIPTION("Intel Bluetooth PCIe transport driver ver " VERSION);
 MODULE_VERSION(VERSION);
 MODULE_LICENSE("GPL");
+
+#if IS_ENABLED(CONFIG_BT_INTEL_PCIE_KUNIT_TEST)
+#include "tests/btintel_pcie_kunit.c"
+#endif
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 1f465278eafd..2e087963ca16 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -948,21 +948,31 @@ struct btintel_pcie_data {
 	bool		pcie_alloc_init;
 };
 
+#if IS_ENABLED(CONFIG_BT_INTEL_PCIE_KUNIT_TEST)
+#include <kunit/static_stub.h>
+#define btintel_test_redirect KUNIT_STATIC_STUB_REDIRECT
+#else
+#define btintel_test_redirect(...) do { } while (0)
+#endif
+
 static inline u32 btintel_pcie_rd_reg32(struct btintel_pcie_data *data,
 					u32 offset)
 {
+	btintel_test_redirect(btintel_pcie_rd_reg32, data, offset);
 	return ioread32(data->base_addr + offset);
 }
 
 static inline void btintel_pcie_wr_reg8(struct btintel_pcie_data *data,
 					u32 offset, u8 val)
 {
+	btintel_test_redirect(btintel_pcie_wr_reg8, data, offset, val);
 	iowrite8(val, data->base_addr + offset);
 }
 
 static inline void btintel_pcie_wr_reg32(struct btintel_pcie_data *data,
 					 u32 offset, u32 val)
 {
+	btintel_test_redirect(btintel_pcie_wr_reg32, data, offset, val);
 	iowrite32(val, data->base_addr + offset);
 }
 
@@ -971,9 +981,9 @@ static inline void btintel_pcie_set_reg_bits(struct btintel_pcie_data *data,
 {
 	u32 r;
 
-	r = ioread32(data->base_addr + offset);
+	r = btintel_pcie_rd_reg32(data, offset);
 	r |= bits;
-	iowrite32(r, data->base_addr + offset);
+	btintel_pcie_wr_reg32(data, offset, r);
 }
 
 static inline void btintel_pcie_clr_reg_bits(struct btintel_pcie_data *data,
@@ -981,9 +991,9 @@ static inline void btintel_pcie_clr_reg_bits(struct btintel_pcie_data *data,
 {
 	u32 r;
 
-	r = ioread32(data->base_addr + offset);
+	r = btintel_pcie_rd_reg32(data, offset);
 	r &= ~bits;
-	iowrite32(r, data->base_addr + offset);
+	btintel_pcie_wr_reg32(data, offset, r);
 }
 
 /* Caller must hold MAC access. The address/data register pair is accessed
diff --git a/drivers/bluetooth/tests/.kunitconfig b/drivers/bluetooth/tests/.kunitconfig
new file mode 100644
index 000000000000..40a01a37a9b9
--- /dev/null
+++ b/drivers/bluetooth/tests/.kunitconfig
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0-only
+CONFIG_KUNIT=y
+CONFIG_NET=y
+CONFIG_BT=y
+CONFIG_PCI=y
+CONFIG_ACPI=y
+CONFIG_BT_INTEL_PCIE=y
+CONFIG_BT_INTEL_PCIE_KUNIT_TEST=y
diff --git a/drivers/bluetooth/tests/btintel_pcie_kunit.c b/drivers/bluetooth/tests/btintel_pcie_kunit.c
new file mode 100644
index 000000000000..bce701c88f57
--- /dev/null
+++ b/drivers/bluetooth/tests/btintel_pcie_kunit.c
@@ -0,0 +1,743 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Included by btintel_pcie.c to exercise private reset paths. */
+#include <kunit/test.h>
+
+struct btintel_test_reset {
+	struct btintel_pcie_data data;
+	unsigned int flrs, pldrs, boots, downloads;
+	int flr_err, pldr_err, boot_err, download_err;
+	bool remove, saw_scratch, wifi, exception;
+	bool split, interleave, new_header;
+	u32 on_unmask, reply, late_causes;
+	u32 regs[SZ_16K / sizeof(u32)];
+};
+
+static struct btintel_test_reset *btintel_ctx(struct btintel_pcie_data *data)
+{
+	return container_of(data, struct btintel_test_reset, data);
+}
+
+/* Only the synchronous test task has KUnit static stubs. Never dispatch
+ * real MMIO or PCI operations to a system workqueue from these tests.
+ */
+#define CSR(ctx, reg) ((ctx)->regs[BTINTEL_PCIE_CSR_##reg / sizeof(u32)])
+
+static u32 btintel_test_read(struct btintel_pcie_data *data, u32 offset)
+{
+	if (WARN_ON_ONCE(offset >= sizeof(btintel_ctx(data)->regs)))
+		return U32_MAX;
+	return btintel_ctx(data)->regs[offset / sizeof(u32)];
+}
+
+static void btintel_test_write(struct btintel_pcie_data *data, u32 offset,
+			       u32 value)
+{
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	u32 *reg;
+
+	if (WARN_ON_ONCE(offset >= sizeof(ctx->regs)))
+		return;
+	reg = &ctx->regs[offset / sizeof(u32)];
+	if (offset == BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK &&
+	    (*reg & ~value & ctx->on_unmask)) {
+		CSR(ctx, MSIX_HW_INT_CAUSES) |= ctx->on_unmask;
+		ctx->on_unmask = 0;
+	}
+	if (offset == BTINTEL_PCIE_CSR_IPC_DOORBELL_VEC_REG &&
+	    (value & BTINTEL_PCIE_CSR_DOORBELL_MBOX_READ_CONFIRM) &&
+	    (ctx->split || ctx->new_header)) {
+		u32 status;
+
+		if (ctx->interleave) {
+			ctx->interleave = false;
+			status = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3;
+		} else if (ctx->split) {
+			ctx->split = false;
+			status = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+			CSR(ctx, MBOX_2_REG) = ctx->new_header ?
+				BTINTEL_PCIE_TOP_RESET_WIFI_ACK :
+				BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+		} else {
+			ctx->new_header = false;
+			ctx->split = true;
+			status = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1;
+		}
+		CSR(ctx, MBOX_STATUS_REG) = status;
+		CSR(ctx, MSIX_HW_INT_CAUSES) |=
+			BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	}
+	if (offset == BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES ||
+	    offset == BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES) {
+		*reg &= ~value;
+		return;
+	}
+	*reg = value;
+}
+
+static int btintel_test_download(struct hci_dev *hdev, bool *fips)
+{
+	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	*fips = false;
+	ctx->downloads++;
+	if (ctx->wifi)
+		btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	if (ctx->exception)
+		btintel_pcie_msix_hw_exp_handler(data);
+	if (ctx->download_err ||
+	    !btintel_test_flag(hdev, INTEL_TOP_RESET))
+		return ctx->download_err;
+	/* Emulate the intentional stop in btintel_boot(). */
+	btintel_clear_flag(hdev, INTEL_TOP_RESET);
+	return -ECANCELED;
+}
+
+static int btintel_test_boot(struct hci_dev *hdev, u32 addr)
+{
+	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->boots++;
+	ctx->saw_scratch = CSR(ctx, FUNC_SCRATCH_CSR) &
+			   BTINTEL_PCIE_TOP_SILENT_REQUEST;
+	if (ctx->remove) {
+		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+		complete(&data->top.reply);
+	}
+	if (ctx->reply)
+		btintel_top_reply(data, ctx->reply);
+	return ctx->boot_err;
+}
+
+static int btintel_test_flr(struct btintel_pcie_data *data)
+{
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->flrs++;
+	if (ctx->remove)
+		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	CSR(ctx, MSIX_HW_INT_CAUSES) |= ctx->late_causes;
+	return ctx->flr_err;
+}
+
+static int btintel_test_pldr(struct btintel_pcie_data *data)
+{
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->pldrs++;
+	if (ctx->remove)
+		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	return ctx->pldr_err;
+}
+
+static void btintel_test_noop(struct work_struct *work)
+{
+}
+
+static void btintel_test_release(struct device *dev)
+{
+	kfree(to_pci_dev(dev));
+}
+
+static void btintel_test_work(struct work_struct *work)
+{
+	struct btintel_pcie_data *data;
+
+	data = container_of(work, struct btintel_pcie_data, reset_work);
+	pci_dev_put(data->pdev);
+}
+
+static bool btintel_test_dispatch(struct btintel_pcie_data *data)
+{
+	return queue_work(data->dump_workqueue, &data->reset_work);
+}
+
+static void btintel_test_run(struct btintel_pcie_data *data)
+{
+	flush_work(&data->reset_work);
+	pci_dev_get(data->pdev);
+	btintel_pcie_reset_work(&data->reset_work);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(btintel_test_put, pci_dev_put, struct pci_dev *);
+KUNIT_DEFINE_ACTION_WRAPPER(btintel_test_destroy, destroy_workqueue,
+			    struct workqueue_struct *);
+
+static int btintel_test_init(struct kunit *test)
+{
+	struct btintel_pcie_data *data;
+	struct btintel_test_reset *ctx;
+	struct btintel_data *intel;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+	data = &ctx->data;
+	data->hdev = kunit_kzalloc(test, sizeof(*data->hdev) + sizeof(*intel),
+				  GFP_KERNEL);
+	if (!data->hdev)
+		return -ENOMEM;
+
+	data->pdev = kzalloc_obj(*data->pdev);
+	if (!data->pdev)
+		return -ENOMEM;
+	device_initialize(&data->pdev->dev);
+	data->pdev->dev.release = btintel_test_release;
+	if (kunit_add_action_or_reset(test, btintel_test_put, data->pdev))
+		return -ENOMEM;
+	data->dump_workqueue = alloc_ordered_workqueue("btintel_test", 0);
+	if (!data->dump_workqueue)
+		return -ENOMEM;
+	if (kunit_add_action_or_reset(test, btintel_test_destroy,
+				      data->dump_workqueue))
+		return -ENOMEM;
+	data->pdev->bus = kunit_kzalloc(test, sizeof(*data->pdev->bus),
+				       GFP_KERNEL);
+	if (!data->pdev->bus)
+		return -ENOMEM;
+	pci_set_drvdata(data->pdev, data);
+	data->pdev->subsystem_device = BTINTEL_PCIE_SUBSYSTEM_ID_PEP;
+	hci_set_drvdata(data->hdev, data);
+	data->hdev->bus = HCI_PCI;
+	intel = hci_get_priv(data->hdev);
+	data->dmp_hdr.cnvi_bt = BTINTEL_HWID_SCP2 << 16;
+	intel->boot_addr = 0x1234;
+	mutex_init(&data->top.setup);
+	mutex_init(&data->top.rx_lock);
+	mutex_init(&data->top.gp1_lock);
+	init_completion(&data->top.reply);
+	init_waitqueue_head(&data->gp0_wait_q);
+	INIT_WORK(&data->reset_work, btintel_test_work);
+	spin_lock_init(&data->irq_lock);
+	spin_lock_init(&data->ipc_lock);
+	spin_lock_init(&data->dev_mem_lock);
+	mutex_init(&data->yoyo.lock);
+	init_waitqueue_head(&data->user_dump_wait_q);
+	init_waitqueue_head(&data->rfkill_wait_q);
+	init_waitqueue_head(&data->tx_wait_q);
+	INIT_WORK(&data->rx_work, btintel_test_noop);
+	INIT_WORK(&data->user_dump_req_work, btintel_test_noop);
+	INIT_WORK(&data->mbox_work, btintel_test_noop);
+	INIT_WORK(&data->fwtrigger_work, btintel_test_noop);
+	INIT_WORK(&data->coredump_work, btintel_test_noop);
+	INIT_WORK(&data->hwexp_work, btintel_test_noop);
+	INIT_DELAYED_WORK(&data->hw_rfkill_work, btintel_test_noop);
+	INIT_DELAYED_WORK(&data->user_dump_work, btintel_test_noop);
+	kunit_activate_static_stub(test, btintel_pcie_rd_reg32,
+				   btintel_test_read);
+	kunit_activate_static_stub(test, btintel_pcie_wr_reg32,
+				   btintel_test_write);
+	kunit_activate_static_stub(test, btintel_pcie_dispatch,
+				   btintel_test_dispatch);
+	kunit_activate_static_stub(test, btintel_pcie_setup_internal,
+				   btintel_test_download);
+	kunit_activate_static_stub(test, btintel_send_intel_reset,
+				   btintel_test_boot);
+	kunit_activate_static_stub(test, btintel_pcie_retry_flr,
+				   btintel_test_flr);
+	kunit_activate_static_stub(test, btintel_pcie_perform_pldr,
+				   btintel_test_pldr);
+	test->priv = data;
+	return 0;
+}
+
+static void btintel_test_split_reply(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_top *r = &data->top;
+
+	r->waiting = true;
+	data->mbox.mbox_status = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1;
+	data->mbox.mbox1 = BTINTEL_PCIE_TOP_SILENT_RESET;
+	data->mbox.mbox2 = BTINTEL_PCIE_TOP_RESET_WIFI_NACK;
+	btintel_top_mailbox(data);
+	KUNIT_EXPECT_FALSE(test, completion_done(&r->reply));
+
+	data->mbox.mbox_status = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+	data->mbox.mbox2 = BTINTEL_PCIE_TOP_RESET_WIFI_ACK;
+	btintel_top_mailbox(data);
+	KUNIT_EXPECT_TRUE(test, try_wait_for_completion(&r->reply));
+	KUNIT_EXPECT_EQ(test, r->response, TOP_ACK);
+
+	/* No new header: this word does not belong to our handshake. */
+	data->mbox.mbox2 = BTINTEL_PCIE_TOP_RESET_WIFI_NACK;
+	btintel_top_mailbox(data);
+	KUNIT_EXPECT_EQ(test, r->response, TOP_ACK);
+}
+
+static void btintel_test_role_switch(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_top *r = &data->top;
+	unsigned long start = jiffies;
+
+	r->waiting = true;
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_ACK);
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQ_ROLE_SWITCH);
+	KUNIT_EXPECT_EQ(test, r->response, TOP_SWITCH);
+	KUNIT_EXPECT_TRUE(test, time_after_eq(r->deadline, start +
+					msecs_to_jiffies(TOP_ROLE_SWITCH_MS)));
+
+	/* Simulate a nearly expired deadline without sleeping. */
+	r->deadline = start + 1;
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQ_ROLE_SWITCH);
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_ACK);
+	KUNIT_EXPECT_EQ(test, r->deadline, start + 1);
+	KUNIT_EXPECT_EQ(test, r->response, TOP_SWITCH);
+}
+
+static void btintel_test_terminal_nack(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_top *r = &data->top;
+
+	r->waiting = true;
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_NACK);
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_ACK);
+	KUNIT_EXPECT_EQ(test, r->response, TOP_NACK);
+	KUNIT_EXPECT_TRUE(test, completion_done(&r->reply));
+}
+
+/* R2: real completion and boot-stage waits, including timeout cleanup. */
+struct btintel_handshake {
+	const char *name;
+	u32 reply;
+	int boot_err;
+	bool busy, remove;
+	enum btintel_pcie_reset_type type;
+};
+
+static const struct btintel_handshake handshakes[] = {
+	{ "ack", BTINTEL_PCIE_TOP_RESET_WIFI_ACK, 0, false, false,
+	  BTINTEL_PCIE_TOP_COMPLETE },
+	{ "nack", BTINTEL_PCIE_TOP_RESET_WIFI_NACK, 0, false, false,
+	  BTINTEL_PCIE_IOSF_PRR_PLDR },
+	{ "unknown", 0xff, 0, false, false, BTINTEL_PCIE_IOSF_PRR_PLDR },
+	{ "no_reply", 0, 0, false, false, BTINTEL_PCIE_IOSF_PRR_PLDR },
+	{ "stage_timeout", BTINTEL_PCIE_TOP_RESET_WIFI_ACK, 0, true, false,
+	  BTINTEL_PCIE_IOSF_PRR_PLDR },
+	{ "command_failure", 0, -EIO, false, false,
+	  BTINTEL_PCIE_IOSF_PRR_PLDR },
+	{ "remove", 0, 0, true, true, BTINTEL_PCIE_IOSF_PRR_FLR },
+	{ "wifi", BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST, 0, false, false,
+	  BTINTEL_PCIE_IOSF_PRR_PLDR },
+};
+
+static void btintel_handshake_name(const struct btintel_handshake *p, char *s)
+{
+	strscpy(s, p->name, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(btintel_handshake, handshakes, btintel_handshake_name);
+
+static void btintel_test_handshake(struct kunit *test)
+{
+	const struct btintel_handshake *p = test->param_value;
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	struct btintel_pcie_top *r = &data->top;
+	int err;
+
+	r->prepare = true;
+	ctx->reply = p->reply;
+	ctx->boot_err = p->boot_err;
+	ctx->remove = p->remove;
+	CSR(ctx, BOOT_STAGE_REG) = p->busy;
+	CSR(ctx, FUNC_SCRATCH_CSR) = BIT(2);
+	err = btintel_pcie_setup(data->hdev);
+	KUNIT_EXPECT_EQ(test, err, p->remove ? -ENODEV : -ECANCELED);
+	KUNIT_EXPECT_EQ(test, data->reset_type, p->type);
+	KUNIT_EXPECT_EQ(test, !p->remove,
+			test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+				 &data->flags));
+	KUNIT_EXPECT_EQ(test, ctx->boots, 1);
+	KUNIT_EXPECT_TRUE(test, ctx->saw_scratch);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, FUNC_SCRATCH_CSR), BIT(2));
+	KUNIT_EXPECT_FALSE(test, r->prepare);
+}
+
+static void btintel_test_image_guard(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct hci_dev *hdev = data->hdev;
+	struct btintel_data *intel = hci_get_priv(hdev);
+	u8 images[] = { BTINTEL_IMG_IML, BTINTEL_IMG_OP, 0xff };
+
+	for (int i = 0; i < ARRAY_SIZE(images); i++) {
+		struct intel_version_tlv ver = { .img_type = images[i] };
+		int err;
+
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
+		err = btintel_bootloader_setup_tlv(hdev, &ver);
+		KUNIT_EXPECT_EQ(test, err, -EALREADY);
+		KUNIT_EXPECT_TRUE(test,
+				  btintel_test_flag(hdev, INTEL_TOP_RESET));
+	}
+	intel->boot_addr = 0;
+	data->top.prepare = true;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(hdev), -ECANCELED);
+	KUNIT_EXPECT_EQ(test, data->reset_type,
+			BTINTEL_PCIE_IOSF_PRR_PLDR);
+	KUNIT_EXPECT_EQ(test, btintel_ctx(data)->boots, 0);
+}
+
+static void btintel_test_boot_address(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct hci_dev *hdev = data->hdev;
+	struct btintel_data *intel = hci_get_priv(hdev);
+	/* Intel Write Boot Params, matching the running version. */
+	const u8 params[] = { 0x0e, 0xfc, 7, 0x78, 0x56, 0x34, 0x12, 0, 0, 0 };
+	struct firmware fw = { .data = params, .size = sizeof(params) };
+	struct intel_version ver = { .fw_variant = 0x23 };
+	u32 addr = 0;
+	int err;
+
+	err = btintel_download_firmware(hdev, &ver, &fw, &addr);
+	KUNIT_EXPECT_EQ(test, err, -EALREADY);
+	KUNIT_EXPECT_EQ(test, intel->boot_addr, 0x12345678);
+	KUNIT_EXPECT_EQ(test, addr, intel->boot_addr);
+	/* The following image has no boot parameters. */
+	fw.size = 0;
+	err = btintel_download_firmware(hdev, &ver, &fw, &addr);
+	KUNIT_EXPECT_EQ(test, err, -EINVAL);
+	KUNIT_EXPECT_EQ(test, intel->boot_addr, 0);
+}
+
+static void btintel_test_version_tlv(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	const u8 value[] = { 0, INTEL_TLV_CNVI_BT, 3, 1, 2, 3 };
+	struct intel_version_tlv ver = {};
+	struct sk_buff *skb;
+	int err;
+
+	skb = bt_skb_alloc(sizeof(value), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	skb_put_data(skb, value, sizeof(value));
+	err = btintel_parse_version_tlv(data->hdev, &ver, skb);
+	kfree_skb(skb);
+	KUNIT_EXPECT_EQ(test, err, -EINVAL);
+	KUNIT_EXPECT_EQ(test, ver.cnvi_bt, 0);
+}
+
+static void btintel_test_boot_mapping(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1 |
+				    BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2 |
+				    BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_BUILD_SPECIFIC_RESOURCES_MAPPING;
+	CSR(ctx, MBOX_2_REG) = 0x8100;
+	CSR(ctx, MBOX_3_REG) = 128;
+	btintel_pcie_msix_gp1_handler(data);
+	KUNIT_EXPECT_EQ(test, data->debug_table_addr, 0x8100);
+	KUNIT_EXPECT_EQ(test, data->debug_table_size, 128);
+	KUNIT_EXPECT_TRUE(test, CSR(ctx, IPC_DOORBELL_VEC_REG) &
+			  BTINTEL_PCIE_CSR_DOORBELL_MBOX_READ_CONFIRM);
+}
+
+static void btintel_test_gp0(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	data->alive_intr_ctxt = BTINTEL_PCIE_ROM;
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_ROM;
+	btintel_pcie_msix_gp0_handler(data);
+	KUNIT_EXPECT_EQ(test, data->alive_intr_ctxt, BTINTEL_PCIE_FW_DL);
+	data->top.waiting = true;
+	KUNIT_EXPECT_FALSE(test, btintel_top_finished(data));
+	CSR(ctx, BOOT_STAGE_REG) = 0;
+	btintel_pcie_msix_gp0_handler(data);
+	KUNIT_EXPECT_TRUE(test, btintel_top_finished(data));
+	KUNIT_EXPECT_FALSE(test, completion_done(&data->top.reply));
+	KUNIT_EXPECT_EQ(test, data->alive_intr_ctxt, BTINTEL_PCIE_FW_DL);
+}
+
+static void btintel_test_rom_ring(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct data_buf bufs[8] = {};
+	struct frbd desc[8] = {};
+	u16 idx[4][BTINTEL_PCIE_NUM_QUEUES] = {};
+
+	data->ia = (struct ia) {
+		.tr_hia = idx[0], .tr_tia = idx[1],
+		.cr_hia = idx[2], .cr_tia = idx[3],
+	};
+	data->rxq.count = ARRAY_SIZE(desc);
+	data->rxq.frbds = desc;
+	data->rxq.bufs = bufs;
+	for (int i = 0; i < ARRAY_SIZE(bufs); i++)
+		bufs[i].data_p_addr = (i + 1) * 4096;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_start_rx(data), 0);
+	KUNIT_EXPECT_EQ(test, data->ia.tr_hia[BTINTEL_PCIE_RXQ_NUM], 5);
+	for (int i = 0; i < 5; i++)
+		KUNIT_EXPECT_EQ(test, desc[i].addr, bufs[i].data_p_addr);
+	KUNIT_EXPECT_EQ(test, desc[5].addr, 0);
+}
+
+static void btintel_test_exception_wait(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_top *r = &data->top;
+
+	r->waiting = true;
+	set_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags);
+	btintel_pcie_msix_hw_exp_handler(data);
+	KUNIT_EXPECT_TRUE(test, completion_done(&r->reply));
+	KUNIT_EXPECT_TRUE(test, btintel_top_finished(data));
+	KUNIT_EXPECT_FALSE(test, btintel_pcie_consume_user_dump(data));
+	KUNIT_EXPECT_TRUE(test, test_bit(BTINTEL_PCIE_CORE_HALTED,
+					 &data->flags));
+}
+
+static void btintel_test_variant(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	u8 variants[] = { 0, BTINTEL_HWID_SCP2 - 1, BTINTEL_HWID_BZRIW };
+
+	for (int i = 0; i < ARRAY_SIZE(variants); i++) {
+		data->dmp_hdr.cnvi_bt = variants[i] << 16;
+		KUNIT_EXPECT_EQ(test, btintel_top_select(data, 0x13),
+				BTINTEL_PCIE_IOSF_PRR_PLDR);
+	}
+	data->dmp_hdr.cnvi_bt = BTINTEL_HWID_SCP2 << 16;
+	KUNIT_EXPECT_EQ(test, btintel_top_select(data, 0x13),
+			BTINTEL_PCIE_TOP_PREPARE);
+	KUNIT_EXPECT_EQ(test, btintel_top_select(data, 0x01),
+			BTINTEL_PCIE_IOSF_PRR_FLR);
+	data->pdev->subsystem_device = 0;
+	KUNIT_EXPECT_EQ(test, btintel_top_select(data, 0x13),
+			BTINTEL_PCIE_IOSF_PRR_PLDR);
+}
+
+static void btintel_test_masked_split(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->interleave = true;
+	ctx->split = true;
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	data->top.ready = true;
+	set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+	btintel_pcie_hci_reset(data->hdev);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 0);
+}
+
+static void btintel_test_unmask_gp1(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	data->top.ready = true;
+	btintel_pcie_disable_interrupts(data);
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1 |
+				    BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	CSR(ctx, MBOX_2_REG) = BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+	ctx->on_unmask = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	btintel_top_replay(data);
+	KUNIT_EXPECT_EQ(test, data->reset_type,
+			BTINTEL_PCIE_IOSF_PRR_PLDR);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+}
+
+static void btintel_test_split_restore(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->split = true;
+	ctx->flr_err = -EIO;
+	ctx->late_causes = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	data->top.ready = true;
+	set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+	btintel_pcie_hci_reset(data->hdev);
+	btintel_test_run(data);
+	KUNIT_EXPECT_FALSE(test, data->top.fragment);
+	KUNIT_EXPECT_EQ(test, data->reset_type,
+			BTINTEL_PCIE_IOSF_PRR_PLDR);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+}
+
+static void btintel_test_wifi_setup(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	btintel_ctx(data)->wifi = true;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(data->hdev), -ECANCELED);
+	KUNIT_EXPECT_EQ(test, btintel_ctx(data)->downloads, 1);
+	KUNIT_EXPECT_EQ(test, data->reset_type, BTINTEL_PCIE_IOSF_PRR_PLDR);
+}
+
+static void btintel_test_early_wifi(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(data->hdev), -ECANCELED);
+	KUNIT_EXPECT_EQ(test, btintel_ctx(data)->downloads, 0);
+	KUNIT_EXPECT_EQ(test, data->reset_type, BTINTEL_PCIE_IOSF_PRR_PLDR);
+}
+
+static void btintel_test_wifi_suspend(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	data->top.ready = true;
+	data->top.suspended = true;
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	KUNIT_EXPECT_FALSE(test, test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+					  &data->flags));
+	btintel_top_resume(data);
+	KUNIT_EXPECT_EQ(test, data->reset_type, BTINTEL_PCIE_IOSF_PRR_PLDR);
+}
+
+static void btintel_test_fallback(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->flr_err = -EIO;
+	btintel_pcie_queue_reset(data, BTINTEL_PCIE_TOP_COMPLETE);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, 1);
+}
+
+static void btintel_test_late_rx(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	KUNIT_EXPECT_EQ(test, btintel_pcie_restart_rx(data), -ECANCELED);
+	set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	KUNIT_EXPECT_EQ(test, btintel_pcie_restart_rx(data), -ENODEV);
+}
+
+static void btintel_test_prepare_exception(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	data->top.prepare = true;
+	btintel_ctx(data)->exception = true;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(data->hdev), -ECANCELED);
+	KUNIT_EXPECT_EQ(test, btintel_ctx(data)->boots, 0);
+	KUNIT_EXPECT_EQ(test, data->reset_type, BTINTEL_PCIE_IOSF_PRR_PLDR);
+}
+
+static void btintel_test_handoff(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_dev_recovery *rec;
+	static const char name[] = "kunit-top";
+	bool unrelated, first, second;
+
+	KUNIT_ASSERT_EQ(test, dev_set_name(&data->pdev->dev, name), 0);
+	rec = kunit_kzalloc(test, struct_size(rec, name, sizeof(name)),
+			    GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, rec);
+	memcpy(rec->name, name, sizeof(name));
+	scoped_guard(spinlock, &btintel_pcie_recovery_lock)
+		list_add(&rec->list, &btintel_pcie_recovery_list);
+	unrelated = btintel_top_claim(data->pdev);
+	scoped_guard(spinlock, &btintel_pcie_recovery_lock)
+		rec->top_owner = current;
+	first = btintel_top_claim(data->pdev);
+	second = btintel_top_claim(data->pdev);
+	scoped_guard(spinlock, &btintel_pcie_recovery_lock)
+		list_del(&rec->list);
+	KUNIT_EXPECT_FALSE(test, unrelated);
+	KUNIT_EXPECT_TRUE(test, first);
+	KUNIT_EXPECT_FALSE(test, second);
+}
+
+static void btintel_test_cancelled_download(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	data->top.prepare = true;
+	btintel_ctx(data)->download_err = -ECANCELED;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(data->hdev), -ECANCELED);
+	KUNIT_EXPECT_EQ(test, btintel_ctx(data)->boots, 0);
+	KUNIT_EXPECT_EQ(test, data->reset_type, BTINTEL_PCIE_IOSF_PRR_PLDR);
+	KUNIT_EXPECT_FALSE(test,
+			   btintel_test_flag(data->hdev, INTEL_TOP_RESET));
+}
+
+static void btintel_test_new_header(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->new_header = true;
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	btintel_top_drain(data);
+	btintel_top_replay(data);
+	KUNIT_EXPECT_TRUE(test, data->top.wifi);
+	KUNIT_EXPECT_FALSE(test, data->top.fragment);
+}
+
+static void btintel_test_preempt_prepare(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	data->top.ready = true;
+	data->top.prepare = true;
+	ctx->pldr_err = -EIO;
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, 1);
+	KUNIT_EXPECT_FALSE(test, data->top.prepare);
+	KUNIT_EXPECT_FALSE(test, data->top.wifi);
+}
+
+static struct kunit_case btintel_reset_cases[] = {
+	KUNIT_CASE(btintel_test_preempt_prepare),
+	KUNIT_CASE(btintel_test_handoff),
+	KUNIT_CASE(btintel_test_cancelled_download),
+	KUNIT_CASE(btintel_test_new_header),
+	KUNIT_CASE(btintel_test_split_reply),
+	KUNIT_CASE(btintel_test_role_switch),
+	KUNIT_CASE(btintel_test_terminal_nack),
+	KUNIT_CASE_PARAM(btintel_test_handshake, btintel_handshake_gen_params),
+	KUNIT_CASE(btintel_test_image_guard),
+	KUNIT_CASE(btintel_test_boot_address),
+	KUNIT_CASE(btintel_test_version_tlv),
+	KUNIT_CASE(btintel_test_boot_mapping),
+	KUNIT_CASE(btintel_test_gp0),
+	KUNIT_CASE(btintel_test_rom_ring),
+	KUNIT_CASE(btintel_test_exception_wait),
+	KUNIT_CASE(btintel_test_variant),
+	KUNIT_CASE(btintel_test_masked_split),
+	KUNIT_CASE(btintel_test_unmask_gp1),
+	KUNIT_CASE(btintel_test_split_restore),
+	KUNIT_CASE(btintel_test_wifi_setup),
+	KUNIT_CASE(btintel_test_early_wifi),
+	KUNIT_CASE(btintel_test_wifi_suspend),
+	KUNIT_CASE(btintel_test_fallback),
+	KUNIT_CASE(btintel_test_late_rx),
+	KUNIT_CASE(btintel_test_prepare_exception),
+	{}
+};
+
+static struct kunit_suite btintel_reset_suite = {
+	.name = "btintel_pcie_reset",
+	.init = btintel_test_init,
+	.test_cases = btintel_reset_cases,
+};
+kunit_test_suite(btintel_reset_suite);
-- 
2.56.1

