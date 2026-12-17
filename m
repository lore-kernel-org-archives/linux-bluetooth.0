Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528879;
	b=eZg+r+NeRu4QKh3Gkz+sXzHusYXuDKamDy6PokqcIaI+I6dveHiyRh3Ae9btO/WlccOr
	 UDzju9UjS6fn/aJCRx0NNL0rc8cs0hTShak+msSzBA8+V1iaT7mcPZOecatpy4P+KZFm8
	 IT0kZcbGZo69EVeJDH/0oN6rZAGMfgmXkpi89kULMtXIBoR2NS24NDi9rNnhyvfhpdv4e
	 Jv22RHPLMTI5ZWzR58C4195CkTdzDreILMVjUM5RGWgvwhLa/SrKMS+5b7nw0sPWsvEyj
	 xg21IxhYMgY6LLYUbYAgWidA+0hpSxgbWQdVY7gv2yHvyfeFGoBFEPvgi7cnunJDEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3HpIq3xKDqwI7lEoCibDpD+RyNMIrkEfQW7OdV3/B8c=;
	b=zy01/vtQjXc+JGUvi1qimQdL464wA+McTzC8GMbhaloH3ypj6ix/JrCxp265dlngl0ly
	 5Q54U0oWZGG9+E4bn5pZd4c4KtVtt2g9X1OvwuV2922FnMNJ+zol6goF8ipFbKyTMq98p
	 hVrPxDHV4d3AWa9vO5EeldthDG8dp0yzsDitCHLRMWiv6hLdcZHuepShI6uZiHViVk4BF
	 b5X2RuBuOhqC9XoN1xy2PUiGQbuDT/zW1cHF7HNXWp7SsIUVDeig5T2oHivpofaktDB4H
	 SAo+DJx8MB6CdXw1M0ScbqSHvtEROhEDVanYJycolmBt3f6MzlSfStK0J5fD++VQU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1pmDmdd;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF386606A334
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF386606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1pmDmdd
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9a19f3f34e9so45961241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528877; x=1798133677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3HpIq3xKDqwI7lEoCibDpD+RyNMIrkEfQW7OdV3/B8c=;
        b=W1pmDmddouhLNIAF7l2ysAlZt40BT+cFlQf3cAfWt69ELgMbe4o0wCbD+nxpg8nMv0
         dnc30+A9lmiZFbL4NFS5UTa91BVYAcmmrM+/BxwUsCq4MbV5ezzAtHYkgrfJjfxb9m+U
         ynlS0wr8XOvh7MInNs3VfuDZdM9cQbEFX6oMnGB1xZBqpu3WKHvbS59TVF7Fmztwgat2
         ActFS8nb0NUb0QQTl1Hj/TGapMDyLgu+sLGsg5d+rZCaIkccIaeJCc6hneBukYbpkPeW
         DRA/U/6wr/rz9StMt+EcmIFo21tRE3QVDyfRDqRF13nxRadwMZMMRRbtULqVafgQcge3
         1eOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528877; x=1798133677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3HpIq3xKDqwI7lEoCibDpD+RyNMIrkEfQW7OdV3/B8c=;
        b=Jc+JL/9gcuo5bqb6SF1+2agspuc/fVTkLKiV1eMPIBu4RW3EiSeQpqypHwdT3RYMYe
         ya3oaJ3or78/GmUtGUbiIC/a1IZBM3Nt+ksr9+NlIFtx3v81lfHHKEXjqQaL9Z9mGBwF
         Jyr1541kC1b/fviyLqv5M8z7yiTS660pkth7JriUoI/UvOcnWqAbGZY1wEQKm+JwgJZl
         ZgSd7K6Uy2/DQFXMLRVRB73Gy8spe6HroGYdZepXaxW1UZCmHVpLNyKOQhZes9sIcif2
         4TIagzjShXjXMhFMIOOVeTjWky+RmvgjdJN2by+6J9YoN8fbkwUTUwhDH/kXzNqLOvW5
         GnsQ==
X-Gm-Message-State: AB4q+uFy0oU++p+0RoWhg6Sj64fsKZSJcVkGYyoiQw+cV7WLtEeOv1Qi
	WXl3RogUBZn8P1rL8hjD6QcgUWGw7Zg1APfLfytfsTptLf+WWTi+Dm/8HJHbUJFR/Kw=
X-Gm-Gg: AZFdTZfSmnKJsn9QiNluzkAfM1uxdY2+UUiWsgS5/dsrRUj3XVj6xsETvxauPIg3xgV
	kAmgRt+wJvlVOqGxnekGX27eI6AhYhY+BUaSigdFWnfCrYjLBTcXDdXsKkHaibQ562KroR9eOe3
	EvhE0/FEDtmHl33mp7Yyan26uOFNKQ7vuHxkYejzySbix8Ls/DJ9thfFfjo+DzlI5bBcEEn4jVf
	XLtURLIu8oPc8d95yJAP2+lFL3HlXwa+NDhDcKtaYraV+K0Iy6+TOwAlV/KQAy3k7LAUUhmWpZ6
	R4sy++6tsgeqe9qpgqtOjOC3akEuaJ0KkYkptWOZQM0LCDJo9Lq/NmS1U0R5D5YeQfTYPJ1fuEK
	3panVk4tXD4++9kHTbGsK1R9/6lAJla7hC99eKrhrdpaaDUS3i2EGwCqeAtA/elx63cqs4kZu5/
	iC4kff30upsMDi9AYDd55rUHiXaAr1TbMU++zNAoMphWxCIcYkjsI4iY4skc+EpbUIeiwqkzwyi
	OBHOCBcpKV1mIjaS5zFGllmEqIgPi4c/xMW3aj19KGh2oc3DW55q1EQqk62R5T3T0HrB8NaMRrd
	bzCU5IHsGbOINwhGUHLhlj7Y+++lTDpWrYqZ7ZVOAM3ufvaZrysbDgGVX2iEOqI2rFA/j1JMJYL
	X/6jUAyaAGBhdSyitsmbiqY9k2+QHxeQCIxkT67/nX3sP8XqqWTT+sdLjrUR4GII1EpXh9+k3cF
	O/
X-Received: by 2002:a05:6102:448b:b0:7db:320c:653d with SMTP id ada2fe7eead31-7dd6c34fd32mr1640603137.30.1797528875525;
        Thu, 17 Dec 2026 09:34:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a16ff5a32dsm3346216241.0.2026.12.17.09.34.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:34:35 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 4/4] Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery
Date: Thu, 17 Dec 2026 12:34:21 -0500
Message-ID: <20261217173421.918633-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173421.918633-1-luiz.dentz@gmail.com>
References: <20261217173421.918633-1-luiz.dentz@gmail.com>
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

Use task-local KUnit stubs for firmware, registers, PCI resets and
power transitions. Observe work dispatch separately and run the actual
reset worker synchronously with its own reference. Use a fixture-owned
queue and managed cleanup so tests do not depend on driver registration.

Exercise firmware parsing, mailbox handoff, timeout and retry limits,
probe failures, suspend and interrupt restoration. Check exception
delivery up to the HCI receive queue. Document what the fixture models
and which interactions require hardware testing.

Inject pending causes at the mask write and exercise split replies,
late exception delivery and recovery across power loss. Exercise the
shared reset failure path with the simulated register bank.

Run the suite with:

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
    --kunitconfig=drivers/bluetooth/tests

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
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

v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 .../device_drivers/bluetooth/btintel_pcie.rst |  107 +
 .../device_drivers/bluetooth/index.rst        |    9 +
 .../networking/device_drivers/index.rst       |    1 +
 MAINTAINERS                                   |    1 +
 drivers/bluetooth/Kconfig                     |   12 +
 drivers/bluetooth/btintel.c                   |    6 +
 drivers/bluetooth/btintel_pcie.c              |   22 +-
 drivers/bluetooth/btintel_pcie.h              |   18 +-
 drivers/bluetooth/tests/.kunitconfig          |    8 +
 drivers/bluetooth/tests/btintel_pcie_kunit.c  | 1804 +++++++++++++++++
 10 files changed, 1982 insertions(+), 6 deletions(-)
 create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
 create mode 100644 Documentation/networking/device_drivers/bluetooth/index.rst
 create mode 100644 drivers/bluetooth/tests/.kunitconfig
 create mode 100644 drivers/bluetooth/tests/btintel_pcie_kunit.c

diff --git a/Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst b/Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
new file mode 100644
index 000000000000..050710a74057
--- /dev/null
+++ b/Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
@@ -0,0 +1,107 @@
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
+Each case starts with fresh, unregistered PCI and HCI devices, driver
+state and recovery history. ``test->priv`` points to the driver's
+``struct btintel_pcie_data``. Its reset object is embedded in
+``struct btintel_test_reset``. Use ``btintel_ctx(data)`` to access the
+simulated registers, inject responses and inspect operation counts.
+
+The test calls the driver's setup, interrupt and recovery functions.
+KUnit static stubs replace operations at the hardware boundary::
+
+  KUnit test task
+    |
+    +-- driver setup, mailbox handlers and reset worker
+          |
+          +-- register access  -> register bank and interrupt causes
+          +-- firmware         -> download result and soft reset reply
+          +-- PCI recovery     -> FLR, PLDR and reprobe results
+          +-- power management -> D-state command result
+          +-- device memory    -> exception dump bytes
+
+Register access
+  The register bank uses the driver's byte offsets. ``CSR(ctx, reg)``
+  sets or inspects a register directly. A driver write to the hardware
+  interrupt cause register clears only the bits written as ones. The
+  fixture also checks that the driver programs the GP1 interrupt vector
+  before unmasking GP1. Setting a cause does not deliver an interrupt:
+  call the handler explicitly or let the reset worker drain the cause.
+
+Firmware and power
+  The download stub can inject a WiFi request or hardware exception
+  during setup. The soft reset stub records whether the request bit was
+  set and can supply a mailbox reply. With no reply the driver waits for
+  its real completion timeout. A separate boot-stage register lets a test
+  distinguish a missing reply from a reply followed by a stalled boot.
+  The power tests control the D-state command result while the driver
+  handles suspend, thaw and error recovery.
+
+PCI recovery
+  The fixture counts function level resets (FLR), product level resets
+  (PLDR) and reprobes. Tests select their return values independently.
+  The default reprobe result is ``-EPROBE_DEFER``. No new driver instance
+  is created. Tests inspect the history left for the next probe or seed
+  that history before calling setup.
+
+Exception delivery
+  The driver parses synthetic dump bytes. Tests can inspect events on
+  the HCI receive queue because its work callback leaves them there.
+  This checks admission and event contents up to the queue, before
+  Bluetooth socket or monitor delivery.
+
+Why the reset worker runs in the test task
+------------------------------------------
+
+KUnit static stubs apply to the calling test task. A workqueue thread
+does not inherit them. Running the hardware-facing worker on that thread
+would bypass the simulated registers and PCI operations.
+
+The fixture therefore separates dispatch from execution:
+
+1. The driver's normal queueing path takes a reset reference and queues
+   ``btintel_test_work()``. This callback signals ``dispatched`` and
+   drops the queued reference. Tests of queueing check that completion.
+2. For tests of recovery itself, ``btintel_test_run()`` flushes the
+   observer, takes a separate reference and calls the real reset worker
+   synchronously. Calling this helper alone does not prove that the
+   driver queued work.
+3. Teardown drains work, releases the synthetic devices and checks that
+   only the fixture's original reset reference remains.
+
+Keep callbacks that touch simulated hardware in the test task. See
+Documentation/dev-tools/kunit/api/functionredirection.rst for the stub API.
+
+Example: a WiFi request during reset
+------------------------------------
+
+``btintel_test_latched_wifi()`` starts with a final Bluetooth FLR pending.
+It delivers the TOP header through GP1, then places the WiFi request in
+the second mailbox and sets the GP1 cause without calling the handler
+again. The real worker drains the pending cause before choosing a reset.
+The test checks that the driver clears GP1, performs one PLDR and no FLR,
+and leaves no pending TOP action for the next probe.
+
+This models the ordering of two notifications. Actual interrupt timing,
+DMA transfers, PCI binding races and the effect of a reset on a live WiFi
+connection still need integration testing.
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
index 31c634e74ce0..47def10dc0b8 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -111,6 +111,7 @@ struct btintel_pcie_dev_recovery {
  */
 struct btintel_reset {
 	struct work_struct work;
+	struct workqueue_struct *wq;
 	refcount_t refs;
 	struct mutex run;
 	struct mutex setup;
@@ -2324,6 +2325,8 @@ static int btintel_pcie_read_device_mem(struct btintel_pcie_data *data,
 	int err;
 	u32 *val = buf;
 
+	btintel_test_redirect(btintel_pcie_read_device_mem, data, buf,
+			      dev_addr, len);
 	/* Get device mac access */
 	mutex_lock(&data->mac_access_lock);
 	err = btintel_pcie_get_mac_access(data);
@@ -5048,7 +5051,7 @@ static void btintel_queue_reset(struct btintel_reset *r)
 	if (r->suspended)
 		return;
 	refcount_inc(&r->refs);
-	if (!queue_work(btintel_pcie_reset_wq, &r->work))
+	if (!queue_work(r->wq, &r->work))
 		btintel_reset_put(r);
 }
 
@@ -5211,6 +5214,7 @@ static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
 	bool fips_crc_failed;
 
+	btintel_test_redirect(btintel_pcie_download, hdev, top);
 	btintel_pcie_fatal_err_load(data);
 
 	while ((err = btintel_pcie_setup_internal(hdev, &fips_crc_failed)) &&
@@ -5607,6 +5611,7 @@ static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 	};
 	struct pci_dev *tmp = NULL;
 
+	btintel_test_redirect(btintel_pcie_perform_pldr, data);
 	bus = pdev->bus;
 	if (!bus)
 		return -ENODEV;
@@ -5662,6 +5667,7 @@ static int btintel_pcie_retry_flr(struct btintel_pcie_data *data)
 {
 	int err, i = 0;
 
+	btintel_test_redirect(btintel_pcie_retry_flr, data);
 	while ((err = pci_try_reset_function(data->pdev)) == -EAGAIN &&
 	       !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
 	       i++ < BTINTEL_PCIE_RESET_BUSY_RETRIES)
@@ -5754,6 +5760,12 @@ static enum btintel_phase btintel_reset_action(struct btintel_reset *r)
 	return RESET_PLDR;
 }
 
+static int btintel_reprobe(struct pci_dev *pdev)
+{
+	btintel_test_redirect(btintel_reprobe, pdev);
+	return device_reprobe(&pdev->dev);
+}
+
 static void btintel_pcie_reset_work(struct work_struct *wk)
 {
 	struct btintel_reset *r = container_of(wk, struct btintel_reset, work);
@@ -5880,7 +5892,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	else
 		rec->next = RESET_NEW;
 	mutex_unlock(&r->run);
-	err = device_reprobe(&pdev->dev);
+	err = btintel_reprobe(pdev);
 	device_lock(&pdev->dev);
 	if (err != -EPROBE_DEFER && !device_is_bound(&pdev->dev) &&
 	    !rec->deferred) {
@@ -6124,6 +6136,7 @@ static int btintel_pcie_bind(struct pci_dev *pdev,
 	mutex_init(&data->reset->run);
 	mutex_init(&data->reset->setup);
 	spin_lock_init(&data->reset->lock);
+	data->reset->wq = btintel_pcie_reset_wq;
 	INIT_WORK(&data->reset->work, btintel_pcie_reset_work);
 
 	spin_lock_init(&data->irq_lock);
@@ -6463,6 +6476,7 @@ static int btintel_pcie_set_dxstate(struct btintel_pcie_data *data, u32 dxstate)
 	long status;
 	u32 dx_intr_timeout_ms = 200;
 
+	btintel_test_redirect(btintel_pcie_set_dxstate, data, dxstate);
 	do {
 		data->gp0_received = false;
 
@@ -6921,3 +6935,7 @@ MODULE_AUTHOR("Tedd Ho-Jeong An <tedd.an@intel.com>");
 MODULE_DESCRIPTION("Intel Bluetooth PCIe transport driver ver " VERSION);
 MODULE_VERSION(VERSION);
 MODULE_LICENSE("GPL");
+
+#if IS_ENABLED(CONFIG_BT_INTEL_PCIE_KUNIT_TEST)
+#include "tests/btintel_pcie_kunit.c"
+#endif
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 6c99f72a21fd..063ef917158f 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -923,21 +923,31 @@ struct btintel_pcie_data {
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
 
@@ -946,9 +956,9 @@ static inline void btintel_pcie_set_reg_bits(struct btintel_pcie_data *data,
 {
 	u32 r;
 
-	r = ioread32(data->base_addr + offset);
+	r = btintel_pcie_rd_reg32(data, offset);
 	r |= bits;
-	iowrite32(r, data->base_addr + offset);
+	btintel_pcie_wr_reg32(data, offset, r);
 }
 
 static inline void btintel_pcie_clr_reg_bits(struct btintel_pcie_data *data,
@@ -956,9 +966,9 @@ static inline void btintel_pcie_clr_reg_bits(struct btintel_pcie_data *data,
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
index 000000000000..83db576aa274
--- /dev/null
+++ b/drivers/bluetooth/tests/btintel_pcie_kunit.c
@@ -0,0 +1,1804 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Included by btintel_pcie.c to exercise private reset paths. */
+#include <kunit/test.h>
+
+struct btintel_test_reset {
+	struct btintel_reset reset;
+	struct completion dispatched;
+	unsigned int flrs, pldrs, probes, downloads, boots;
+	unsigned int dumps, errors;
+	unsigned int cause_reads;
+	int flr_err, pldr_err, probe_err, boot_err, download_err, pm_err;
+	bool wifi, exception, remove, saw_scratch, bad_order;
+	bool split;
+	u32 on_unmask;
+	u32 reply, late_causes;
+	u8 dump[32];
+	u32 regs[SZ_16K / sizeof(u32)];
+};
+
+static struct btintel_test_reset *btintel_ctx(struct btintel_pcie_data *data)
+{
+	return container_of(data->reset, struct btintel_test_reset, reset);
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
+	if (offset == BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES)
+		btintel_ctx(data)->cause_reads++;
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
+	if (ctx->split && offset == BTINTEL_PCIE_CSR_IPC_DOORBELL_VEC_REG &&
+	    (value & BTINTEL_PCIE_CSR_DOORBELL_MBOX_READ_CONFIRM)) {
+		ctx->split = false;
+		CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+		CSR(ctx, MBOX_2_REG) = BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+		CSR(ctx, MSIX_HW_INT_CAUSES) |=
+			BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	}
+	if (offset == BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES ||
+	    offset == BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES) {
+		*reg &= ~value;
+		return;
+	}
+	if (offset == BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK &&
+	    (*reg & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1) &&
+	    !(value & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1) &&
+	    !((u8 *)ctx->regs)[BTINTEL_PCIE_CSR_MSIX_IVAR(0x21)])
+		ctx->bad_order = true;
+	*reg = value;
+}
+
+static void btintel_test_ivar(struct btintel_pcie_data *data, u32 offset,
+			      u8 value)
+{
+	if (WARN_ON_ONCE(offset >= sizeof(btintel_ctx(data)->regs)))
+		return;
+	((u8 *)btintel_ctx(data)->regs)[offset] = value;
+}
+
+static int btintel_test_dx(struct btintel_pcie_data *data, u32 state)
+{
+	return btintel_ctx(data)->pm_err;
+}
+
+static int btintel_test_download(struct hci_dev *hdev, bool top)
+{
+	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->downloads++;
+	if (ctx->wifi)
+		btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	if (ctx->exception)
+		btintel_pcie_msix_hw_exp_handler(data);
+	if (ctx->download_err || !top)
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
+		complete(&data->reset->reply);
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
+static int btintel_test_reprobe(struct pci_dev *pdev)
+{
+	struct btintel_test_reset *ctx = btintel_ctx(pci_get_drvdata(pdev));
+
+	ctx->probes++;
+	return ctx->probe_err;
+}
+
+static int btintel_test_mem(struct btintel_pcie_data *data, void *buf,
+			    u32 addr, int len)
+{
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	if (len > sizeof(ctx->dump))
+		return -EIO;
+	memcpy(buf, ctx->dump, len);
+	return 0;
+}
+
+static void btintel_test_dump_work(struct work_struct *work)
+{
+	struct btintel_pcie_data *data;
+
+	data = container_of(work, struct btintel_pcie_data, coredump_work);
+	btintel_ctx(data)->dumps++;
+	clear_bit(BTINTEL_PCIE_COREDUMP_INPROGRESS, &data->flags);
+}
+
+static void btintel_test_error_work(struct work_struct *work)
+{
+	struct btintel_pcie_data *data;
+
+	data = container_of(work, struct btintel_pcie_data, hwexp_work);
+	btintel_ctx(data)->errors++;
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
+/* Consume the queued reference without touching PCI hardware. */
+static void btintel_test_work(struct work_struct *work)
+{
+	struct btintel_test_reset *ctx;
+
+	ctx = container_of(work, struct btintel_test_reset, reset.work);
+	complete(&ctx->dispatched);
+	btintel_reset_put(&ctx->reset);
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
+	struct btintel_reset *r;
+	struct btintel_data *intel;
+
+	data = kunit_kzalloc(test, sizeof(*data), GFP_KERNEL);
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	if (!data || !ctx)
+		return -ENOMEM;
+	init_completion(&ctx->dispatched);
+	r = &ctx->reset;
+	r->history = kunit_kzalloc(test, sizeof(*r->history), GFP_KERNEL);
+	data->hdev = kunit_kzalloc(test, sizeof(*data->hdev) + sizeof(*intel),
+				  GFP_KERNEL);
+	if (!r->history || !data->hdev)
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
+	r->wq = data->dump_workqueue;
+	pci_set_drvdata(data->pdev, data);
+	data->pdev->subsystem_device = BTINTEL_PCIE_SUBSYSTEM_ID_PEP;
+	hci_set_drvdata(data->hdev, data);
+	data->hdev->bus = HCI_PCI;
+	data->hdev->workqueue = data->dump_workqueue;
+	skb_queue_head_init(&data->hdev->rx_q);
+	INIT_WORK(&data->hdev->rx_work, btintel_test_noop);
+	intel = hci_get_priv(data->hdev);
+	data->dmp_hdr.cnvi_bt = BTINTEL_HWID_SCP2 << 16;
+	intel->boot_addr = 0x1234;
+	ctx->probe_err = -EPROBE_DEFER;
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
+	INIT_WORK(&data->coredump_work, btintel_test_dump_work);
+	INIT_WORK(&data->hwexp_work, btintel_test_error_work);
+	INIT_DELAYED_WORK(&data->hw_rfkill_work, btintel_test_noop);
+	INIT_DELAYED_WORK(&data->user_dump_work, btintel_test_noop);
+	kunit_activate_static_stub(test, btintel_pcie_rd_reg32,
+				   btintel_test_read);
+	kunit_activate_static_stub(test, btintel_pcie_wr_reg32,
+				   btintel_test_write);
+	kunit_activate_static_stub(test, btintel_pcie_wr_reg8,
+				   btintel_test_ivar);
+	kunit_activate_static_stub(test, btintel_pcie_download,
+				   btintel_test_download);
+	kunit_activate_static_stub(test, btintel_send_intel_reset,
+				   btintel_test_boot);
+	kunit_activate_static_stub(test, btintel_pcie_retry_flr,
+				   btintel_test_flr);
+	kunit_activate_static_stub(test, btintel_pcie_perform_pldr,
+				   btintel_test_pldr);
+	kunit_activate_static_stub(test, btintel_reprobe, btintel_test_reprobe);
+	kunit_activate_static_stub(test, btintel_pcie_set_dxstate,
+				   btintel_test_dx);
+	kunit_activate_static_stub(test, btintel_pcie_read_device_mem,
+				   btintel_test_mem);
+	data->reset = r;
+	r->owner = data;
+	r->phase = RESET_IDLE;
+	mutex_init(&r->run);
+	mutex_init(&r->setup);
+	mutex_init(&r->rx_lock);
+	mutex_init(&r->gp1_lock);
+	spin_lock_init(&r->lock);
+	init_completion(&r->reply);
+	init_waitqueue_head(&data->gp0_wait_q);
+	refcount_set(&r->refs, 1);
+	INIT_WORK(&r->work, btintel_test_work);
+	test->priv = data;
+	return 0;
+}
+
+static void btintel_test_exit(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r;
+
+	if (!data)
+		return;
+	r = data->reset;
+	flush_work(&r->work);
+	cancel_delayed_work_sync(&data->hw_rfkill_work);
+	cancel_delayed_work_sync(&data->user_dump_work);
+	flush_workqueue(data->dump_workqueue);
+	skb_queue_purge(&data->hdev->rx_q);
+	KUNIT_EXPECT_EQ(test, refcount_read(&r->refs), 1);
+}
+
+/* Wait for the dispatch observer, then run the real worker in the test
+ * task so all hardware callbacks use this test's stubs.
+ */
+static void btintel_test_run(struct btintel_pcie_data *data)
+{
+	struct btintel_reset *r = data->reset;
+
+	flush_work(&r->work);
+	refcount_inc(&r->refs);
+	btintel_pcie_reset_work(&r->work);
+}
+
+static void btintel_test_split_reply(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+
+	r->phase = TOP_WAIT;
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
+	struct btintel_reset *r = data->reset;
+	unsigned long start = jiffies;
+
+	r->phase = TOP_WAIT;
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
+	struct btintel_reset *r = data->reset;
+
+	r->phase = TOP_WAIT;
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_NACK);
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_ACK);
+	KUNIT_EXPECT_EQ(test, r->response, TOP_NACK);
+	KUNIT_EXPECT_TRUE(test, completion_done(&r->reply));
+}
+
+static void btintel_test_wifi_preempts_flr(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+
+	btintel_pcie_reset(data, RESET_FLR, false);
+	data->mbox.mbox_status = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1 |
+				 BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+	data->mbox.mbox1 = BTINTEL_PCIE_TOP_SILENT_RESET;
+	data->mbox.mbox2 = BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+	btintel_top_mailbox(data);
+	KUNIT_EXPECT_EQ(test, btintel_reset_action(r), RESET_PLDR);
+	KUNIT_EXPECT_FALSE(test, r->history->wifi);
+	KUNIT_EXPECT_EQ(test, r->history->expires, 0);
+}
+
+static void btintel_test_budget(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+
+	r->history->expires = TIME64_MAX;
+	btintel_pcie_reset(data, TOP_PREPARE, true);
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_IDLE);
+	r->history->extra = true;
+	btintel_pcie_reset(data, TOP_PREPARE, true);
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_PLDR);
+	KUNIT_EXPECT_FALSE(test, r->history->extra);
+}
+
+static void btintel_test_suspend(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+	struct btintel_test_reset *ctx;
+
+	ctx = container_of(r, struct btintel_test_reset, reset);
+	r->phase = TOP_WAIT;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_suspend_begin(data), -EBUSY);
+	r->phase = RESET_NEW;
+	r->history->next = TOP_WAIT;
+	r->history->extra = true;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_suspend_begin(data), 0);
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_PLDR);
+	flush_work(&r->work);
+	KUNIT_EXPECT_FALSE(test, completion_done(&ctx->dispatched));
+	btintel_pcie_suspend_end(data, true);
+	flush_work(&r->work);
+	KUNIT_EXPECT_TRUE(test, completion_done(&ctx->dispatched));
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_PLDR);
+	KUNIT_EXPECT_EQ(test, r->history->next, RESET_NEW);
+	KUNIT_EXPECT_FALSE(test, r->history->extra);
+}
+
+static void btintel_test_removing(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	KUNIT_EXPECT_EQ(test, btintel_pcie_restart_rx(data), -ENODEV);
+	KUNIT_EXPECT_TRUE(test, btintel_retry_blocked(data));
+	btintel_pcie_reset(data, TOP_PREPARE, true);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_IDLE);
+	KUNIT_EXPECT_EQ(test, data->reset->history->expires, 0);
+}
+
+/* R1: exercise both sides of setup's publication point. */
+static void btintel_test_wifi_setup(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	struct btintel_reset *r = data->reset;
+
+	ctx->wifi = true;
+	ctx->download_err = -ETIMEDOUT;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(data->hdev), -ECANCELED);
+	KUNIT_EXPECT_TRUE(test, btintel_retry_blocked(data));
+	KUNIT_EXPECT_FALSE(test, test_bit(BTINTEL_PCIE_SETUP_DONE,
+					  &data->flags));
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_PLDR);
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->downloads, 1);
+	KUNIT_EXPECT_EQ(test, r->history->expires, 0);
+}
+
+static void btintel_test_early_wifi(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct hci_dev *hdev = data->hdev;
+
+	data->hdev = NULL;
+	data->reset->phase = RESET_NEW;
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_NEW);
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(hdev), -ECANCELED);
+	KUNIT_EXPECT_PTR_EQ(test, data->hdev, hdev);
+	data->hdev = hdev;
+	KUNIT_EXPECT_EQ(test, btintel_ctx(data)->downloads, 0);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_PLDR);
+}
+
+static void btintel_test_setup_exception(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->exception = true;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(data->hdev), -ECANCELED);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_PLDR);
+	KUNIT_EXPECT_TRUE(test, btintel_retry_blocked(data));
+	flush_workqueue(data->dump_workqueue);
+	KUNIT_EXPECT_EQ(test, ctx->errors, 1);
+	KUNIT_EXPECT_EQ(test, ctx->dumps, 1);
+}
+
+/* R2: real completion and boot-stage waits, including timeout cleanup. */
+struct btintel_handshake {
+	const char *name;
+	u32 reply;
+	int boot_err;
+	bool busy, remove;
+	enum btintel_phase phase;
+};
+
+static const struct btintel_handshake handshakes[] = {
+	{ "ack", BTINTEL_PCIE_TOP_RESET_WIFI_ACK, 0, false, false,
+	  TOP_COMPLETE },
+	{ "nack", BTINTEL_PCIE_TOP_RESET_WIFI_NACK, 0, false, false,
+	  RESET_PLDR },
+	{ "unknown", 0xff, 0, false, false, RESET_PLDR },
+	{ "no_reply", 0, 0, false, false, RESET_PLDR },
+	{ "stage_timeout", BTINTEL_PCIE_TOP_RESET_WIFI_ACK, 0, true, false,
+	  RESET_PLDR },
+	{ "command_failure", 0, -EIO, false, false, RESET_PLDR },
+	{ "remove", 0, 0, true, true, RESET_FAILED },
+	{ "wifi", BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST, 0, false, false,
+	  RESET_PLDR },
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
+	struct btintel_reset *r = data->reset;
+	int err;
+
+	r->history->next = TOP_WAIT;
+	ctx->reply = p->reply;
+	ctx->boot_err = p->boot_err;
+	ctx->remove = p->remove;
+	CSR(ctx, BOOT_STAGE_REG) = p->busy;
+	CSR(ctx, FUNC_SCRATCH_CSR) = BIT(2);
+	err = btintel_pcie_setup(data->hdev);
+	KUNIT_EXPECT_EQ(test, err, p->remove ? -ENODEV : -ECANCELED);
+	KUNIT_EXPECT_EQ(test, r->phase, p->phase);
+	KUNIT_EXPECT_EQ(test, ctx->boots, 1);
+	KUNIT_EXPECT_TRUE(test, ctx->saw_scratch);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, FUNC_SCRATCH_CSR), BIT(2));
+	KUNIT_EXPECT_EQ(test, r->history->next, RESET_NEW);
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
+	data->reset->history->next = TOP_WAIT;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(hdev), -ECANCELED);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_PLDR);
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
+	data->reset->phase = RESET_NEW;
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
+	data->reset->phase = TOP_WAIT;
+	KUNIT_EXPECT_FALSE(test, btintel_top_finished(data));
+	CSR(ctx, BOOT_STAGE_REG) = 0;
+	btintel_pcie_msix_gp0_handler(data);
+	KUNIT_EXPECT_TRUE(test, btintel_top_finished(data));
+	KUNIT_EXPECT_FALSE(test, completion_done(&data->reset->reply));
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
+/* R3/R4: drive the worker through quiesce, fallback and handoff. */
+struct btintel_attempt {
+	const char *name;
+	enum btintel_phase phase;
+	int flr_err, pldr_err, probe_err;
+	unsigned int flrs, pldrs, probes;
+	enum btintel_phase next;
+};
+
+static const struct btintel_attempt attempts[] = {
+	{ "prepare", TOP_PREPARE, 0, 0, -EPROBE_DEFER, 1, 0, 1, TOP_WAIT },
+	{ "complete", TOP_COMPLETE, 0, 0, -EPROBE_DEFER, 1, 0, 1,
+	  TOP_COMPLETE },
+	{ "unbound", TOP_COMPLETE, 0, 0, 0, 1, 0, 1, RESET_NEW },
+	{ "probe_failed", TOP_PREPARE, 0, 0, -ENOMEM, 1, 0, 1, RESET_NEW },
+	{ "first_flr_failed", TOP_PREPARE, -EIO, 0, -EPROBE_DEFER,
+	  1, 1, 1, RESET_NEW },
+	{ "final_flr_failed", TOP_COMPLETE, -ETIMEDOUT, 0, -EPROBE_DEFER,
+	  1, 1, 1, RESET_NEW },
+	{ "unsupported", RESET_PLDR, 0, -EOPNOTSUPP, -EPROBE_DEFER,
+	  1, 1, 1, RESET_NEW },
+	{ "both_failed", RESET_PLDR, -EIO, -EIO, 0, 1, 1, 0, RESET_NEW },
+	{ "busy_flr", TOP_COMPLETE, -EAGAIN, 0, 0, 1, 0, 0, RESET_NEW },
+	{ "busy_pldr", RESET_PLDR, 0, -EBUSY, 0, 0, 1, 0, RESET_NEW },
+};
+
+static void btintel_attempt_name(const struct btintel_attempt *p, char *s)
+{
+	strscpy(s, p->name, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(btintel_attempt, attempts, btintel_attempt_name);
+
+static void btintel_test_attempt(struct kunit *test)
+{
+	const struct btintel_attempt *p = test->param_value;
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	struct btintel_reset *r = data->reset;
+
+	ctx->flr_err = p->flr_err;
+	ctx->pldr_err = p->pldr_err;
+	ctx->probe_err = p->probe_err;
+	r->phase = p->phase;
+	r->history->recovering = true;
+	if (p->phase == RESET_PLDR) {
+		r->history->next = TOP_WAIT;
+		r->history->extra = true;
+	}
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, p->flrs);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, p->pldrs);
+	KUNIT_EXPECT_EQ(test, ctx->probes, p->probes);
+	KUNIT_EXPECT_EQ(test, r->history->next, p->next);
+	KUNIT_EXPECT_EQ(test, r->history->recovering,
+			p->probe_err == -EPROBE_DEFER);
+	KUNIT_EXPECT_EQ(test, r->history->expires, 0);
+	if (!p->probes) {
+		KUNIT_EXPECT_FALSE(test, r->history->extra);
+		KUNIT_EXPECT_EQ(test, r->phase, RESET_FAILED);
+		KUNIT_EXPECT_PTR_EQ(test, r->owner, data);
+	} else {
+		KUNIT_EXPECT_NULL(test, r->owner);
+	}
+}
+
+static void btintel_test_variant(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+	u8 variants[] = { 0, BTINTEL_HWID_SCP2 - 1, BTINTEL_HWID_BZRIW };
+
+	for (int i = 0; i < ARRAY_SIZE(variants); i++) {
+		data->dmp_hdr.cnvi_bt = variants[i] << 16;
+		btintel_pcie_hw_error(data->hdev, 0x13);
+		KUNIT_EXPECT_EQ(test, r->phase, RESET_PLDR);
+		flush_work(&r->work);
+		r->phase = RESET_IDLE;
+		r->history->recovering = false;
+		r->history->expires = 0;
+	}
+	data->dmp_hdr.cnvi_bt = BTINTEL_HWID_SCP2 << 16;
+	data->pdev->subsystem_device = 0;
+	btintel_pcie_hw_error(data->hdev, 0x13);
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_PLDR);
+}
+
+static void btintel_test_post_top_budget(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+	time64_t start = ktime_get_boottime_seconds();
+
+	r->history->next = TOP_COMPLETE;
+	r->history->recovering = true;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_setup(data->hdev), 0);
+	KUNIT_EXPECT_FALSE(test, r->history->recovering);
+	KUNIT_EXPECT_GE(test, r->history->expires,
+			start + BTINTEL_PCIE_RESET_WINDOW_SECS);
+	data->dmp_hdr.cnvi_bt = 0;
+	btintel_pcie_hw_error(data->hdev, 0x13);
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_PLDR);
+	btintel_ctx(data)->pldr_err = -EBUSY;
+	btintel_test_run(data);
+	KUNIT_EXPECT_FALSE(test, r->history->recovering);
+	btintel_pcie_hw_error(data->hdev, 0x13);
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_FAILED);
+	r->history->expires = start;
+	data->dmp_hdr.cnvi_bt = BTINTEL_HWID_SCP2 << 16;
+	btintel_pcie_hw_error(data->hdev, 0x13);
+	KUNIT_EXPECT_EQ(test, r->phase, TOP_PREPARE);
+}
+
+static void btintel_test_persistent_exception(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+
+	/* Even if the window expired during probe, this is the same
+	 * recovery sequence. A second failure cannot buy a new reset.
+	 */
+	r->history->recovering = true;
+	r->history->expires = 0;
+	btintel_ctx(data)->exception = true;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(data->hdev), -ENOSPC);
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_FAILED);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, btintel_ctx(data)->pldrs, 0);
+}
+
+static void btintel_test_latched_wifi(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	data->reset->phase = TOP_COMPLETE;
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	btintel_pcie_msix_gp1_handler(data);
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+	CSR(ctx, MBOX_2_REG) = BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 0);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+	KUNIT_EXPECT_EQ(test, data->reset->history->next, RESET_NEW);
+}
+
+static void btintel_test_late_wifi(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	data->reset->phase = RESET_FLR;
+	ctx->late_causes = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	ctx->flr_err = -EIO;
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1 |
+				    BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	CSR(ctx, MBOX_2_REG) = BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+	btintel_test_run(data);
+	KUNIT_ASSERT_EQ(test, data->reset->phase, RESET_PLDR);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, 1);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+}
+
+static void btintel_test_revoked_worker(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	btintel_pcie_reset(data, RESET_FLR, false);
+	data->reset->owner = NULL;
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 0);
+	KUNIT_EXPECT_EQ(test, ctx->probes, 0);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_MASK), 0);
+}
+
+static void btintel_test_deferred_bind(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_dev_recovery *rec = data->reset->history;
+
+	/* A deferred probe may leave device_reprobe() returning zero. */
+	data->reset->phase = TOP_PREPARE;
+	btintel_ctx(data)->probe_err = 0;
+	rec->recovering = true;
+	rec->deferred = true;
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, rec->next, TOP_WAIT);
+	KUNIT_EXPECT_TRUE(test, rec->recovering);
+	rec->wifi = true;
+	btintel_drop_intent(rec);
+	KUNIT_EXPECT_EQ(test, rec->next, RESET_NEW);
+	KUNIT_EXPECT_FALSE(test, rec->deferred || rec->recovering || rec->wifi);
+}
+
+/* R5: setup, cancelled power-on, S0ix and power loss. */
+static void btintel_test_power_on(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+
+	r->phase = RESET_SETUP;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_suspend_begin(data), -EBUSY);
+	r->phase = RESET_NEW;
+	INIT_WORK(&data->hdev->power_on, btintel_test_noop);
+	hci_dev_set_flag(data->hdev, HCI_SETUP);
+	cancel_work_sync(&data->hdev->power_on);
+	KUNIT_ASSERT_EQ(test, btintel_pcie_suspend_begin(data), 0);
+	KUNIT_EXPECT_EQ(test, btintel_pcie_setup(data->hdev), -EBUSY);
+	KUNIT_EXPECT_EQ(test, btintel_ctx(data)->downloads, 0);
+	btintel_pcie_suspend_end(data, false);
+	KUNIT_EXPECT_FALSE(test, r->suspended);
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_NEW);
+}
+
+static void btintel_test_power_loss(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	struct btintel_reset *r = data->reset;
+	enum btintel_phase phases[] = { TOP_PREPARE, TOP_COMPLETE };
+
+	for (int i = 0; i < ARRAY_SIZE(phases); i++) {
+		r->phase = phases[i];
+		KUNIT_ASSERT_EQ(test, btintel_pcie_suspend_begin(data), 0);
+		btintel_test_run(data);
+		KUNIT_EXPECT_EQ(test, ctx->flrs, 0);
+		KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_MASK), 0);
+		btintel_pcie_suspend_end(data, true);
+		KUNIT_EXPECT_EQ(test, r->phase, RESET_FLR);
+		flush_work(&r->work);
+	}
+}
+
+static void btintel_test_thaw(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	btintel_pcie_config_msix(data);
+	KUNIT_ASSERT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), 0);
+	KUNIT_EXPECT_TRUE(test, data->reset->suspended);
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_ROM;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1 |
+		BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_thaw(&data->pdev->dev), 0);
+	KUNIT_EXPECT_FALSE(test, data->reset->suspended);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+	KUNIT_EXPECT_TRUE(test, CSR(ctx, IPC_DOORBELL_VEC_REG) &
+			  BTINTEL_PCIE_CSR_DOORBELL_MBOX_READ_CONFIRM);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_MASK) &
+			BTINTEL_ASYNC_CAUSES, 0);
+}
+
+static void btintel_test_abort_suspend(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	u32 mask;
+
+	ctx->pm_err = -EBUSY;
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_ROM;
+	btintel_pcie_config_msix(data);
+	KUNIT_EXPECT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), -EBUSY);
+	KUNIT_EXPECT_FALSE(test, data->reset->suspended);
+	mask = CSR(ctx, MSIX_HW_INT_MASK);
+	KUNIT_EXPECT_EQ(test, mask & BTINTEL_ASYNC_CAUSES, 0);
+	KUNIT_EXPECT_NE(test, mask & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HW_RFKILL,
+			0);
+}
+
+static void btintel_test_resume_lost_fw(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+	KUNIT_ASSERT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), 0);
+	ctx->pm_err = -EBUSY;
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_ROM;
+	btintel_pcie_thaw(&data->pdev->dev);
+	KUNIT_EXPECT_FALSE(test, data->reset->suspended);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_FLR);
+	flush_workqueue(data->dump_workqueue);
+	KUNIT_EXPECT_EQ(test, ctx->dumps, 1);
+}
+
+static void btintel_test_blocked_tx(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct hci_dev *hdev = data->hdev;
+	struct sk_buff *skb;
+
+	skb = bt_skb_alloc(0, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	data->reset->phase = RESET_SETUP;
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	KUNIT_EXPECT_EQ(test, btintel_pcie_send_frame(hdev, skb), -ENODEV);
+	data->reset->history->wifi = false;
+	set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	KUNIT_EXPECT_EQ(test, btintel_pcie_send_frame(hdev, skb), -ENODEV);
+	kfree_skb(skb);
+}
+
+/* R6: the boot stage after a failed reset, not a cached value, decides
+ * whether the original binding can resume interrupt delivery.
+ */
+struct btintel_stage {
+	const char *name;
+	u32 stage;
+	bool setup, ready;
+};
+
+static const struct btintel_stage stages[] = {
+	{ "rom", BTINTEL_PCIE_CSR_BOOT_STAGE_ROM, false, true },
+	{ "iml", BTINTEL_PCIE_CSR_BOOT_STAGE_IML, false, true },
+	{ "operational", BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW, true, true },
+	{ "lost_firmware", BTINTEL_PCIE_CSR_BOOT_STAGE_ROM, true, false },
+	{ "bar_unavailable", U32_MAX, true, false },
+	{ "halted", BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW |
+		    BTINTEL_PCIE_CSR_BOOT_STAGE_DEVICE_HALTED, true, false },
+	{ "d3", BTINTEL_PCIE_CSR_BOOT_STAGE_ROM |
+		BTINTEL_PCIE_CSR_BOOT_STAGE_D3_STATE_READY, false, false },
+	{ "locked", BTINTEL_PCIE_CSR_BOOT_STAGE_IML |
+		    BTINTEL_PCIE_CSR_BOOT_STAGE_IML_LOCKDOWN, false, false },
+};
+
+static void btintel_stage_name(const struct btintel_stage *p, char *s)
+{
+	strscpy(s, p->name, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(btintel_stage, stages, btintel_stage_name);
+
+static void btintel_test_stage(struct kunit *test)
+{
+	const struct btintel_stage *p = test->param_value;
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	u32 mask;
+
+	if (p->setup)
+		set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+	data->reset->phase = RESET_FLR;
+	ctx->flr_err = -ETIMEDOUT;
+	CSR(ctx, BOOT_STAGE_REG) = p->stage;
+	if (p->stage == U32_MAX)
+		CSR(ctx, MSIX_HW_INT_CAUSES) = U32_MAX;
+	btintel_test_run(data);
+	mask = CSR(ctx, MSIX_HW_INT_MASK);
+	KUNIT_EXPECT_FALSE(test, data->reset->exception);
+	KUNIT_EXPECT_EQ(test, test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags),
+			!p->ready);
+	if (!p->ready) {
+		u32 expected = U32_MAX;
+
+		if (p->stage != U32_MAX &&
+		    !(p->stage & BTINTEL_PCIE_CSR_BOOT_STAGE_D3_STATE_READY))
+			expected &= ~BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+		KUNIT_EXPECT_EQ(test, mask, expected);
+		KUNIT_EXPECT_TRUE(test, btintel_retry_blocked(data));
+		return;
+	}
+	KUNIT_EXPECT_FALSE(test, ctx->bad_order);
+	KUNIT_EXPECT_EQ(test, mask & BTINTEL_ASYNC_CAUSES, 0);
+	KUNIT_EXPECT_EQ(test, !p->setup,
+			!!(mask & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HW_RFKILL));
+	KUNIT_EXPECT_EQ(test, data->reset->phase,
+			p->setup ? RESET_IDLE : RESET_FAILED);
+}
+
+#ifdef CONFIG_ACPI
+static void btintel_test_wifi_ownership(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_wifi_unbind unbind = {
+		.dev = &data->pdev->dev,
+		.task = current,
+	};
+	unsigned long event = BUS_NOTIFY_UNBOUND_DRIVER;
+
+	btintel_pcie_wifi_notify(&unbind.nb, event, &data->hdev->dev);
+	KUNIT_EXPECT_FALSE(test, unbind.detached);
+	btintel_pcie_wifi_notify(&unbind.nb, BUS_NOTIFY_UNBIND_DRIVER,
+				 unbind.dev);
+	KUNIT_EXPECT_FALSE(test, unbind.detached);
+	btintel_pcie_wifi_notify(&unbind.nb, event, unbind.dev);
+	KUNIT_EXPECT_TRUE(test, unbind.detached);
+	/* A concurrent unbind is not ours to reverse. */
+	unbind.task = &init_task;
+	btintel_pcie_wifi_notify(&unbind.nb, event, unbind.dev);
+	KUNIT_EXPECT_FALSE(test, unbind.detached);
+}
+#endif
+
+static void btintel_test_latched_exception(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+	data->reset->phase = RESET_FLR;
+	ctx->flr_err = -EIO;
+	ctx->late_causes = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP;
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW;
+	btintel_test_run(data);
+	KUNIT_EXPECT_TRUE(test, data->reset->exception);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+	btintel_pcie_msix_hw_exp_handler(data);
+	flush_workqueue(data->dump_workqueue);
+	KUNIT_EXPECT_EQ(test, ctx->errors, 1);
+	KUNIT_EXPECT_EQ(test, ctx->dumps, 1);
+	data->dbg_path_cache = BTINTEL_PCIE_DRAM;
+	btintel_pcie_user_dump_req_worker(&data->user_dump_req_work);
+	flush_workqueue(data->dump_workqueue);
+	KUNIT_EXPECT_EQ(test, ctx->dumps, 2);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, IPC_CONTROL_REG), 0);
+}
+
+/* R7: the exception reader gets bytes from a synthetic memory window. */
+static void btintel_test_dump_tlv(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	const u8 stream[] = {
+		2, 1, 0, 0xaa,
+		1, 3, 0, HCI_EV_HARDWARE_ERROR, 1, 0x13,
+		2, 1, 0, 0xbb,
+		1, 3, 0, HCI_EV_HARDWARE_ERROR, 1, 0x00,
+	};
+
+	data->dmp_hdr.cnvi_top = BTINTEL_CNVI_SCP2;
+	data->dump_info.exception_dump_addr = 0x100;
+	data->dump_info.exception_dump_len = sizeof(ctx->dump);
+	put_unaligned_le32(BTINTEL_PCIE_MAGIC_NUM, ctx->dump);
+	memcpy(ctx->dump + 4, stream, sizeof(stream));
+	btintel_pcie_read_hwexp(data);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, TOP_PREPARE);
+}
+
+static void btintel_test_truncated_dump(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	data->dmp_hdr.cnvi_top = BTINTEL_CNVI_SCP2;
+	data->dump_info.exception_dump_addr = 0x100;
+	data->dump_info.exception_dump_len = 8;
+	put_unaligned_le32(BTINTEL_PCIE_MAGIC_NUM, ctx->dump);
+	ctx->dump[4] = 1;
+	ctx->dump[5] = 3;
+	ctx->dump[7] = HCI_EV_HARDWARE_ERROR;
+	btintel_pcie_read_hwexp(data);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_FLR);
+}
+
+static void btintel_test_exception_wait(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+
+	r->phase = TOP_WAIT;
+	set_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags);
+	btintel_pcie_msix_hw_exp_handler(data);
+	KUNIT_EXPECT_TRUE(test, completion_done(&r->reply));
+	KUNIT_EXPECT_TRUE(test, btintel_top_finished(data));
+	KUNIT_EXPECT_FALSE(test, btintel_pcie_consume_user_dump(data));
+	KUNIT_EXPECT_TRUE(test, test_bit(BTINTEL_PCIE_CORE_HALTED,
+					 &data->flags));
+}
+
+static void btintel_test_unreadable_dump(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	data->dmp_hdr.cnvi_top = BTINTEL_CNVI_SCP2;
+	data->dump_info.exception_dump_addr = 0x100;
+	data->dump_info.exception_dump_len = 64;
+	btintel_pcie_read_hwexp(data);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_FLR);
+}
+
+static void btintel_test_hci_delivery(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct hci_dev *hdev = data->hdev;
+	const u8 event[] = { HCI_EV_HARDWARE_ERROR, 1, 0x13 };
+	struct sk_buff *skb;
+
+	/* Stop at the real HCI RX queue, before socket fanout. */
+	set_bit(HCI_INIT, &hdev->flags);
+	btintel_pcie_deliver_hw_error(data, 0x13);
+	clear_bit(HCI_INIT, &hdev->flags);
+	hci_dev_set_flag(hdev, HCI_USER_CHANNEL);
+	set_bit(HCI_UP, &hdev->flags);
+	btintel_pcie_deliver_hw_error(data, 0x13);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_IDLE);
+	KUNIT_ASSERT_EQ(test, skb_queue_len(&hdev->rx_q), 2);
+	skb_queue_walk(&hdev->rx_q, skb) {
+		KUNIT_EXPECT_EQ(test, hci_skb_pkt_type(skb), HCI_EVENT_PKT);
+		KUNIT_ASSERT_EQ(test, skb->len, sizeof(event));
+		KUNIT_EXPECT_MEMEQ(test, skb->data, event, sizeof(event));
+	}
+
+	/* The user-channel flag can outlive the receiver during close. */
+	clear_bit(HCI_UP, &hdev->flags);
+	btintel_pcie_deliver_hw_error(data, 0x13);
+	KUNIT_EXPECT_EQ(test, skb_queue_len(&hdev->rx_q), 2);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, TOP_PREPARE);
+}
+
+static void btintel_test_unbudgeted_reset(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_dev_recovery *rec = data->reset->history;
+
+	rec->extra = true;
+	btintel_pcie_hci_reset(data->hdev);
+	btintel_test_run(data);
+	KUNIT_EXPECT_FALSE(test, rec->recovering);
+	KUNIT_EXPECT_FALSE(test, rec->extra);
+}
+
+static void btintel_test_wifi_budget(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	btintel_top_reply(data, BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST);
+	btintel_test_run(data);
+	KUNIT_EXPECT_FALSE(test, data->reset->history->recovering);
+	KUNIT_EXPECT_EQ(test, data->reset->history->expires, 0);
+}
+
+static void btintel_test_setup_failure(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	data->reset->history->recovering = true;
+	btintel_ctx(data)->download_err = -EIO;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_setup(data->hdev), -EIO);
+	btintel_pcie_hw_error(data->hdev, 0x13);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, TOP_PREPARE);
+}
+
+static void btintel_test_remove_flr(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->remove = true;
+	btintel_pcie_hci_reset(data->hdev);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->probes, 0);
+}
+
+static void btintel_test_remove_pldr(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->remove = true;
+	ctx->pldr_err = -EIO;
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_ROM;
+	btintel_pcie_reset(data, RESET_PLDR, false);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 0);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_MASK), U32_MAX);
+}
+
+static void btintel_test_abort_hwexp(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->pm_err = -EBUSY;
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_DEVICE_HALTED;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), -EBUSY);
+	flush_workqueue(data->dump_workqueue);
+	KUNIT_EXPECT_EQ(test, ctx->errors, 1);
+	KUNIT_EXPECT_EQ(test, ctx->dumps, 1);
+	KUNIT_EXPECT_TRUE(test, data->reset->exception);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+}
+
+static void btintel_test_abort_wifi(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	u32 gp1 = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+
+	ctx->pm_err = -EBUSY;
+	set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_DEVICE_HALTED;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), -EBUSY);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_MASK) & gp1, 0);
+}
+
+static void btintel_test_masked_split(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->split = true;
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	btintel_pcie_hci_reset(data->hdev);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 0);
+}
+
+static void btintel_test_vendor_reset(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->pldr_err = -EOPNOTSUPP;
+	vendor_reset_store(&data->pdev->dev, NULL, "0", 1);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 0);
+}
+
+static void btintel_test_retry_wifi(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	data->reset->phase = RESET_SETUP;
+	btintel_pcie_config_msix(data);
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1 |
+				    BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	CSR(ctx, MBOX_2_REG) = BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	KUNIT_EXPECT_FALSE(test, btintel_pcie_quiesce_download(data));
+	KUNIT_EXPECT_TRUE(test, data->reset->history->wifi);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_MASK), ~data->hw_init_mask);
+}
+
+static void btintel_test_abort_lost_fw(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	btintel_ctx(data)->pm_err = -EBUSY;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), -EBUSY);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_FLR);
+}
+
+static void btintel_test_late_rx(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	data->reset->phase = RESET_PLDR;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_restart_rx(data), -ECANCELED);
+}
+
+/* Model the request lock taken by fatal error injection from rfkill. */
+static void btintel_test_rfkill(struct work_struct *work)
+{
+	struct btintel_pcie_data *data;
+
+	data = container_of(work, struct btintel_pcie_data,
+			    hw_rfkill_work.work);
+	mutex_lock(&data->hdev->req_lock);
+	mutex_unlock(&data->hdev->req_lock);
+}
+
+static void btintel_test_rfkill_locking(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct hci_dev *hdev = data->hdev;
+	int err;
+
+	mutex_init(&hdev->req_lock);
+	INIT_DELAYED_WORK(&data->hw_rfkill_work, btintel_test_rfkill);
+	mutex_lock(&hdev->req_lock);
+	err = btintel_pcie_setup(hdev);
+	mutex_unlock(&hdev->req_lock);
+	KUNIT_ASSERT_EQ(test, err, 0);
+	flush_delayed_work(&data->hw_rfkill_work);
+	btintel_pcie_hci_reset(hdev);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, btintel_ctx(data)->flrs, 1);
+}
+
+static void btintel_test_rejected_owner(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_dev_recovery *rec = data->reset->history;
+
+	rec->recovering = true;
+	rec->expires = TIME64_MAX;
+	btintel_ctx(data)->exception = true;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_setup(data->hdev), -ENOSPC);
+	KUNIT_EXPECT_FALSE(test, rec->recovering);
+	btintel_pcie_hw_error(data->hdev, 0);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_FAILED);
+	/* Independent, unbudgeted recovery remains available. */
+	btintel_pcie_hci_reset(data->hdev);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_FLR);
+}
+
+static void btintel_test_setup_contention(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_reset *r = data->reset;
+	int err;
+
+	/* Suspend holds run but has not yet claimed the device. */
+	r->phase = RESET_NEW;
+	mutex_lock(&r->run);
+	err = btintel_pcie_setup(data->hdev);
+	mutex_unlock(&r->run);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, r->phase, RESET_IDLE);
+}
+
+static void btintel_test_resume_hwexp(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+	KUNIT_ASSERT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), 0);
+	ctx->pm_err = -EBUSY;
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_DEVICE_HALTED;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_thaw(&data->pdev->dev), -EBUSY);
+	flush_workqueue(data->dump_workqueue);
+	KUNIT_EXPECT_EQ(test, ctx->errors, 1);
+	KUNIT_EXPECT_EQ(test, ctx->dumps, 1);
+	KUNIT_EXPECT_TRUE(test, data->reset->exception);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+	KUNIT_EXPECT_FALSE(test, data->reset->suspended);
+	KUNIT_EXPECT_FALSE(test, btintel_pcie_resetting(data));
+}
+
+static void btintel_test_wifi_preempts_complete(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_dev_recovery *rec = data->reset->history;
+
+	rec->recovering = true;
+	rec->next = TOP_COMPLETE;
+	btintel_ctx(data)->wifi = true;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_setup(data->hdev), -ECANCELED);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_PLDR);
+	KUNIT_EXPECT_EQ(test, rec->expires, 0);
+	KUNIT_EXPECT_FALSE(test, rec->extra);
+}
+
+static void btintel_test_early_variant(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_data *intel = hci_get_priv(data->hdev);
+
+	/* Running firmware can skip the common download preparation. */
+	intel->cnvi_bt = 0;
+	data->dmp_hdr.cnvi_bt = BTINTEL_HWID_SCP2 << 16;
+	btintel_pcie_hw_error(data->hdev, 0x13);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, TOP_PREPARE);
+}
+
+static void btintel_test_gp1_only(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	u16 idx[BTINTEL_PCIE_NUM_QUEUES] = {};
+	u32 masked = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP0 |
+		     BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2;
+
+	data->ia.cr_hia = idx;
+	data->ia.cr_tia = idx;
+	data->alive_intr_ctxt = BTINTEL_PCIE_ROM;
+	btintel_pcie_disable_interrupts(data);
+	btintel_pcie_restore_gp1(data);
+	CSR(ctx, MSIX_FH_INT_CAUSES) = 3;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = masked |
+		BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	btintel_pcie_irq_msix_handler(0, &data->msix_entries[0]);
+	KUNIT_EXPECT_TRUE(test, data->reset->fragment);
+	KUNIT_EXPECT_FALSE(test, data->gp0_received);
+	KUNIT_EXPECT_FALSE(test, data->rfkill_wait_done);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), masked);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_FH_INT_CAUSES), 3);
+}
+
+static void btintel_test_inaccessible_irq(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	u16 idx[BTINTEL_PCIE_NUM_QUEUES] = {};
+
+	data->ia.cr_hia = idx;
+	data->ia.cr_tia = idx;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = U32_MAX;
+	CSR(ctx, MSIX_FH_INT_CAUSES) = U32_MAX;
+	CSR(ctx, MSIX_HW_INT_MASK) = U32_MAX;
+	CSR(ctx, MSIX_FH_INT_MASK) = U32_MAX;
+	btintel_pcie_irq_msix_handler(0, &data->msix_entries[0]);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), U32_MAX);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_FH_INT_CAUSES), U32_MAX);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_AUTOMASK_ST), 0);
+}
+
+static void btintel_test_fragment_timeout(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	KUNIT_ASSERT_TRUE(test, btintel_pcie_quiesce_download(data));
+	KUNIT_EXPECT_FALSE(test, data->reset->fragment);
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+	CSR(ctx, MBOX_2_REG) = BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+	btintel_pcie_msix_gp1_handler(data);
+	KUNIT_EXPECT_FALSE(test, data->reset->history->wifi);
+}
+
+static void btintel_test_fragment_abort(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	data->reset->fragment = true;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = U32_MAX;
+	btintel_pcie_finish_gp1(data);
+	KUNIT_EXPECT_FALSE(test, data->reset->fragment);
+	KUNIT_EXPECT_EQ(test, ctx->cause_reads, 1);
+	set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	data->reset->fragment = true;
+	btintel_pcie_finish_gp1(data);
+	KUNIT_EXPECT_FALSE(test, data->reset->fragment);
+	KUNIT_EXPECT_EQ(test, ctx->cause_reads, 1);
+}
+
+static void btintel_test_post_top_exception(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_dev_recovery *rec = data->reset->history;
+
+	rec->recovering = true;
+	rec->next = TOP_COMPLETE;
+	btintel_ctx(data)->exception = true;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_setup(data->hdev), -ECANCELED);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_PLDR);
+	KUNIT_EXPECT_FALSE(test, rec->extra);
+	KUNIT_EXPECT_TRUE(test, rec->recovering);
+}
+
+static void btintel_test_quiesced_suspend(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+
+	data->reset->phase = RESET_FLR;
+	data->reset->quiesced = true;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_suspend_begin(data), -EBUSY);
+	KUNIT_EXPECT_FALSE(test, data->reset->suspended);
+}
+
+static void btintel_test_delayed_exception(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	data->reset->history->recovering = true;
+	ctx->exception = true;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_setup(data->hdev), -ENOSPC);
+	flush_workqueue(data->dump_workqueue);
+	KUNIT_ASSERT_EQ(test, ctx->errors, 1);
+	/* The dump finishes after the window expired. Its event must
+	 * still be delivered, but it cannot start a second sequence.
+	 */
+	btintel_pcie_deliver_hw_error(data, 0x13);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->pldrs + ctx->flrs, 0);
+	KUNIT_EXPECT_EQ(test, ctx->probes, 0);
+}
+
+static void btintel_test_expired_exception(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_pcie_dev_recovery *rec = data->reset->history;
+
+	rec->expires = TIME64_MAX;
+	btintel_ctx(data)->exception = true;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_setup(data->hdev), -ENOSPC);
+	rec->expires = 0;
+	set_bit(HCI_INIT, &data->hdev->flags);
+	btintel_pcie_deliver_hw_error(data, 0x13);
+	KUNIT_EXPECT_EQ(test, skb_queue_len(&data->hdev->rx_q), 1);
+	btintel_pcie_hw_error(data->hdev, 0x13);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_FAILED);
+	KUNIT_EXPECT_FALSE(test, rec->recovering);
+}
+
+static void btintel_test_vendor_power_loss(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->pldr_err = -EOPNOTSUPP;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), 0);
+	vendor_reset_store(&data->pdev->dev, NULL, "0", 1);
+	btintel_pcie_restore(&data->pdev->dev);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->probes, 1);
+}
+
+static void btintel_test_vendor_resume_failure(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	ctx->pldr_err = -EOPNOTSUPP;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), 0);
+	vendor_reset_store(&data->pdev->dev, NULL, "0", 1);
+	ctx->pm_err = -EBUSY;
+	btintel_pcie_thaw(&data->pdev->dev);
+	btintel_test_run(data);
+	KUNIT_EXPECT_EQ(test, ctx->flrs, 1);
+	KUNIT_EXPECT_EQ(test, ctx->probes, 1);
+}
+
+static void btintel_test_thaw_hwexp(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+	KUNIT_ASSERT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), 0);
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_DEVICE_HALTED;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_thaw(&data->pdev->dev), 0);
+	flush_workqueue(data->dump_workqueue);
+	KUNIT_EXPECT_EQ(test, ctx->errors, 1);
+	KUNIT_EXPECT_EQ(test, ctx->dumps, 1);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+	KUNIT_EXPECT_FALSE(test, delayed_work_pending(&data->hw_rfkill_work));
+}
+
+static void btintel_test_unmask_hwexp(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	KUNIT_ASSERT_EQ(test, btintel_pcie_freeze(&data->pdev->dev), 0);
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW;
+	ctx->on_unmask = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP;
+	KUNIT_ASSERT_EQ(test, btintel_pcie_thaw(&data->pdev->dev), 0);
+	flush_workqueue(data->dump_workqueue);
+	KUNIT_EXPECT_EQ(test, ctx->errors, 1);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_MASK) &
+			BTINTEL_ASYNC_CAUSES,
+			BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP);
+}
+
+static void btintel_test_d3_gp1(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	u32 gp1 = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_D3_STATE_READY;
+	CSR(ctx, MSIX_HW_INT_CAUSES) = gp1;
+	btintel_pcie_drain_gp1(data);
+	btintel_pcie_irq_msix_handler(0, &data->msix_entries[0]);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), gp1);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, IPC_DOORBELL_VEC_REG), 0);
+}
+
+static void btintel_test_unmask_gp1(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+
+	btintel_pcie_disable_interrupts(data);
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1 |
+				    BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	CSR(ctx, MBOX_2_REG) = BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+	ctx->on_unmask = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+	btintel_pcie_restore_gp1(data);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_PLDR);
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
+	btintel_pcie_hci_reset(data->hdev);
+	btintel_test_run(data);
+	KUNIT_EXPECT_FALSE(test, data->reset->fragment);
+	KUNIT_EXPECT_EQ(test, data->reset->phase, RESET_PLDR);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+}
+
+static void btintel_test_download_reset_failure(struct kunit *test)
+{
+	struct btintel_pcie_data *data = test->priv;
+	struct btintel_test_reset *ctx = btintel_ctx(data);
+	u32 gp1 = BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+
+	data->reset->phase = RESET_SETUP;
+	KUNIT_ASSERT_TRUE(test, btintel_pcie_quiesce_download(data));
+	CSR(ctx, FUNC_CTRL_REG) = BTINTEL_PCIE_CSR_FUNC_CTRL_BUS_MASTER_STS;
+	CSR(ctx, BOOT_STAGE_REG) = BTINTEL_PCIE_CSR_BOOT_STAGE_DEVICE_HALTED;
+	CSR(ctx, MBOX_STATUS_REG) = BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1 |
+				    BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
+	CSR(ctx, MBOX_1_REG) = BTINTEL_PCIE_TOP_SILENT_RESET;
+	CSR(ctx, MBOX_2_REG) = BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST;
+	ctx->on_unmask = gp1;
+	KUNIT_EXPECT_EQ(test, btintel_pcie_reset_download(data), -ENODEV);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_MASK), ~gp1);
+	KUNIT_EXPECT_FALSE(test, ctx->bad_order);
+	KUNIT_EXPECT_TRUE(test, data->reset->history->wifi);
+	KUNIT_EXPECT_EQ(test, CSR(ctx, MSIX_HW_INT_CAUSES), 0);
+}
+
+static struct kunit_case btintel_reset_cases[] = {
+	KUNIT_CASE(btintel_test_download_reset_failure),
+	KUNIT_CASE(btintel_test_delayed_exception),
+	KUNIT_CASE(btintel_test_expired_exception),
+	KUNIT_CASE(btintel_test_vendor_power_loss),
+	KUNIT_CASE(btintel_test_vendor_resume_failure),
+	KUNIT_CASE(btintel_test_thaw_hwexp),
+	KUNIT_CASE(btintel_test_unmask_hwexp),
+	KUNIT_CASE(btintel_test_d3_gp1),
+	KUNIT_CASE(btintel_test_unmask_gp1),
+	KUNIT_CASE(btintel_test_split_restore),
+	KUNIT_CASE(btintel_test_quiesced_suspend),
+	KUNIT_CASE(btintel_test_fragment_abort),
+	KUNIT_CASE(btintel_test_post_top_exception),
+	KUNIT_CASE(btintel_test_rejected_owner),
+	KUNIT_CASE(btintel_test_setup_contention),
+	KUNIT_CASE(btintel_test_resume_hwexp),
+	KUNIT_CASE(btintel_test_wifi_preempts_complete),
+	KUNIT_CASE(btintel_test_early_variant),
+	KUNIT_CASE(btintel_test_gp1_only),
+	KUNIT_CASE(btintel_test_inaccessible_irq),
+	KUNIT_CASE(btintel_test_fragment_timeout),
+	KUNIT_CASE(btintel_test_rfkill_locking),
+	KUNIT_CASE(btintel_test_late_rx),
+	KUNIT_CASE(btintel_test_abort_lost_fw),
+	KUNIT_CASE(btintel_test_retry_wifi),
+	KUNIT_CASE(btintel_test_unbudgeted_reset),
+	KUNIT_CASE(btintel_test_wifi_budget),
+	KUNIT_CASE(btintel_test_setup_failure),
+	KUNIT_CASE(btintel_test_remove_flr),
+	KUNIT_CASE(btintel_test_remove_pldr),
+	KUNIT_CASE(btintel_test_abort_hwexp),
+	KUNIT_CASE(btintel_test_abort_wifi),
+	KUNIT_CASE(btintel_test_masked_split),
+	KUNIT_CASE(btintel_test_vendor_reset),
+	KUNIT_CASE(btintel_test_wifi_setup),
+	KUNIT_CASE(btintel_test_early_wifi),
+	KUNIT_CASE(btintel_test_setup_exception),
+	KUNIT_CASE(btintel_test_wifi_preempts_flr),
+	KUNIT_CASE(btintel_test_latched_wifi),
+	KUNIT_CASE(btintel_test_late_wifi),
+	KUNIT_CASE(btintel_test_blocked_tx),
+	KUNIT_CASE(btintel_test_boot_address),
+	KUNIT_CASE(btintel_test_version_tlv),
+	KUNIT_CASE(btintel_test_image_guard),
+	KUNIT_CASE(btintel_test_boot_mapping),
+	KUNIT_CASE(btintel_test_gp0),
+	KUNIT_CASE(btintel_test_rom_ring),
+	KUNIT_CASE(btintel_test_split_reply),
+	KUNIT_CASE(btintel_test_role_switch),
+	KUNIT_CASE(btintel_test_terminal_nack),
+	KUNIT_CASE_PARAM(btintel_test_handshake, btintel_handshake_gen_params),
+	KUNIT_CASE(btintel_test_variant),
+	KUNIT_CASE(btintel_test_budget),
+	KUNIT_CASE(btintel_test_post_top_budget),
+	KUNIT_CASE(btintel_test_persistent_exception),
+	KUNIT_CASE_PARAM(btintel_test_attempt, btintel_attempt_gen_params),
+	KUNIT_CASE(btintel_test_removing),
+	KUNIT_CASE(btintel_test_revoked_worker),
+	KUNIT_CASE(btintel_test_deferred_bind),
+	KUNIT_CASE(btintel_test_suspend),
+	KUNIT_CASE(btintel_test_power_on),
+	KUNIT_CASE(btintel_test_power_loss),
+	KUNIT_CASE(btintel_test_thaw),
+	KUNIT_CASE(btintel_test_abort_suspend),
+	KUNIT_CASE(btintel_test_resume_lost_fw),
+#ifdef CONFIG_ACPI
+	KUNIT_CASE(btintel_test_wifi_ownership),
+#endif
+	KUNIT_CASE_PARAM(btintel_test_stage, btintel_stage_gen_params),
+	KUNIT_CASE(btintel_test_latched_exception),
+	KUNIT_CASE(btintel_test_dump_tlv),
+	KUNIT_CASE(btintel_test_truncated_dump),
+	KUNIT_CASE(btintel_test_unreadable_dump),
+	KUNIT_CASE(btintel_test_exception_wait),
+	KUNIT_CASE(btintel_test_hci_delivery),
+	{}
+};
+
+static struct kunit_suite btintel_reset_suite = {
+	.name = "btintel_pcie_reset",
+	.init = btintel_test_init,
+	.exit = btintel_test_exit,
+	.test_cases = btintel_reset_cases,
+};
+kunit_test_suite(btintel_reset_suite);
-- 
2.56.1

