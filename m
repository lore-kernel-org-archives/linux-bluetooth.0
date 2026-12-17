Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528872;
	b=K16jUlFfsPpCR5OEM2uyJglk0pTd0gQJTQLQjgW/p/BVHQu6zDX7Gtz81XaHJ2owoPIT
	 D75Nq/UeKSN+tuwTSOyGG3u/vRTWDCBS+QyO7KfesLBUNLAtGc8Th0kgKTIzoU7reu18i
	 PXEyKJTTKUtcifkH3Smo0M7mQiQRRmS1yjUu7vVL6F1xTbQeBg6Uz9UXSV5Q8IjsVnkU2
	 TTKWR2QfmStDb7gMlPNTuQ4Hugi4/aVU27R1uKSFxICVqOkvgdH2FaiTTssZFSra46eD7
	 mtCQ3Gp+W5mBC3tROl9eXMr+LwhT7nJysthiHYWS5K5sYMV65iNV1gEexzqrRNqQ0wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zJRy5bKrXArflHp95J9JUFINBSdO4EkUcFEaCBiY0OY=;
	b=uBBu++tf+WTnjEzUPHS3Bz7Z/TedF8f74y5QIxrKsYjnFZf+jc6axPe7ZE/2KjVhyBkP
	 cmMbbcG0GYnVt9pVFt/hUDAM2Xlqmda2NuSMOTAoJLjsIj0RR+IKEmV+QZLBG8oGMnfnr
	 V1p5iplzwPWCcWNOZu7QOQNjFUXEpRRUFmhZetR6MoM6LXdig46+C0FONeG2M+yCXCnPl
	 d7CcTwD1lDt3hhNCr0c2JG6RiDPp5shMDeQ+FxpTwulGq7c4KRtfYeVmP+jNGP7SFw8Td
	 4H2YbTOb3gT36hylJqvxR9ZkRo7+drVeMjEzP/tUV9BZeq/RGOIpQA/yqKMTOUD701g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oiuWeW6C;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71C9606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C71C9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oiuWeW6C
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so269627241.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528871; x=1798133671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJRy5bKrXArflHp95J9JUFINBSdO4EkUcFEaCBiY0OY=;
        b=oiuWeW6C5+xEFxZDivQul/OKRAsL9X6nNynjp7I84G9xn/DwtyeingMU/eXCtPkguc
         YBIES2Q5ZW52zuh1Bjlg7NwezcLUBsFPot0BDEbfvQ301U9Ws/RPctU3/6WfE5HW82h1
         RWNJvq/fsqUjgV9iyzgo+asuVUMYyCsETQ0yP1JigjObZz+EMFOboD/wapzOUIcUPyYO
         aiFP/uwwfrPy0m3C+8AawjGeTpEyXkVayF/xIe+vlXy0DXZqf9kQrgrKQi2MGrFIZy/3
         DmzlHft3IDOpYayQKbW0FcQLx7wq4ALQS8HMLT6Regk34RpUrXA/rcR/WP51BDHi9wLE
         L3rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528871; x=1798133671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zJRy5bKrXArflHp95J9JUFINBSdO4EkUcFEaCBiY0OY=;
        b=MP8O08l/uu2CZFpDgMrFMwEVrmkdYazvDB5loTXFjMUX/HmlgUcmajksj+mv7UtzpR
         1qdKgSjwKHTh6qhfEh8y8FuccRBTcdX+uZtRilRk6Jn0ZNfNX/yneZQ5GOCmy8zOYc1j
         bYROh0+3jpedHnxuZzKfxac3O0qma+WP7z+nmYQRGTnhtMolqkj5zTCgYKeX6ro/iMfJ
         U55Y3zt7XwO1v++TGoV1e1HwfqwMOKzmdace6QzwbarIQgvW+WWAlkmiLouWWv5K53jb
         16iIEaBfL2szikOZOlB4tXQzAog8NHhOC19qPaQ1X16R9vjoQ7+vLZFG/+BZmFrVb8zC
         a7sA==
X-Gm-Message-State: AB4q+uGW4l02Jo2amXvmduDj2eCNoGcC45jImwzFAZtKK8Lt72gToG+V
	gLeqkx3aAQNG1P+AcMQUSzxVYsJRgItW2m/tIvN3J4wSxsncaTT4S0XjeYFl/9O97d0=
X-Gm-Gg: AZFdTZcBzPw/shfIe4Xa2Pm0//PgmZ6dBg+S6Yuc88ET2oTSPZEVuDLuYYMIoLfkV29
	0DD8qPPUsfH1URbdzwIuA/b7UhVtOF0k8rxfLpP2pAioflag0wL+Dg4BxX/h32J1A5mSPcPSau9
	QhtFp9PY1yvasybLPNpDugnSN9PhRED7MZbPentqeNuFHAdAiPmAmq1VWMTjy4SnKap9n3l1h6N
	E+CPysQjvJodveZd3T6szdPAvB9flQ7uhk9T1VajfaOKfsj3o0kgT6xo9GI/NbtkG1WlBVIPqCZ
	Kdff4nigCqODHBVqiMvc9Z/k9AAazdXsBlUUrrUG681nkW6xa93chM0hhcaztxJ9g9UP/6VuPE9
	1P9xMQ5pp/s4N9/thq/c5ZWdxrnzmKKKK68UC9H+T+7VNPvKsUZsOX4YUfNbFTzDK4xqUGD/pp8
	IqnxKacQQ4eburG36UwEpI7w5wsbtFVgZD3TcyVabTjdCNQRpnQawCY0Ld/DwNysBD6xbwF3b8v
	jG4pv9qNSrttGxiWQ3Bq8HTI3eiXLG90bUQr2WVbfT2GkAECn+46nTOa4EbLYOYnJ+/RgoDlrja
	+kr3oEdplOo5t2mbM2i1JZpE7XZiciNgApTImrriL5tVWs8v6bWupxHcFnd4kLZhrWhE0d7BLhd
	ItsAdAbSuqO3WRY74bp4yDcFECHuQJFvfVtssCv4EdxgZRTtB0ScAnsGnNoPfdF9wUwP6UreZD1
	bx
X-Received: by 2002:a05:6102:14a1:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7dd6c332806mr995485137.28.1797528870700;
        Thu, 17 Dec 2026 09:34:30 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a16ff5a32dsm3346216241.0.2026.12.17.09.34.29
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:34:30 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 0/4] Bluetooth: btintel_pcie: Add TOP silent reset
Date: Thu, 17 Dec 2026 12:34:17 -0500
Message-ID: <20261217173421.918633-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Intel PCIe Bluetooth controllers currently request a product level reset
(PLDR) for hardware error 0x13. This also resets the WiFi function. On
supported controllers, a TOP silent reset lets Bluetooth recover without
unbinding the WiFi driver.

Changes in v4:
- Handle each halted controller's exception once, even if its HCI event
  arrives after the retry window expires.
- Let mandatory resume recovery supersede a queued sysfs reset. Check
  for masked exceptions even when D0 entry reports success.
- Avoid GP1 mailbox access in D3. Restore GP1 after failed firmware
  retry resets and check for pending messages after unmasking.
- Add ten KUnit cases and rebase on bluetooth-next at a2de9855e7e0.

Changes in v3:
- Separate setup lifetime from the worker mutex so transient contention
  cannot abort initial power-on. Release ownership on rejected recovery.
- Filter both interrupt masks and claim latched hardware exceptions on
  failed D0 entry as well as failed D3 entry.
- Use the transport's version information for reset selection. Discard
  incomplete GP1 messages before reset and release the PCI rescan lock
  while waiting for a second mailbox word.
- Grant post-TOP credit after checking for WiFi preemption.
- Add 11 KUnit cases.
- Drop Chandrashekar's btintel hooks, applied separately to
  bluetooth-next as e2f15cb01d5e.

Changes in v2:
- Drop the PCI reset failure fix, now applied separately to
  bluetooth-next as 66a149cbae29.
- Preserve PLDR-only sysfs requests and separate automatic recovery
  from operational resets. Avoid waiting for rfkill work under the HCI
  request lock and recheck removal after a hardware reset.
- Drain ROM RX restart and split mailbox messages before resetting.
  Handle latched exceptions and restore GP1 on failed D3 entry.
- Extend KUnit coverage from 62 to 75 cases and isolate test resources.

Two hardware questions remain for Intel reviewers. The series retains
the original behavior in both cases:

1. Should a WiFi TOP request (0x101) trigger PLDR, or should Bluetooth
   wait for WiFi to reset TOP and then reprobe only Bluetooth?
2. Should the driver select PeP by PCI subsystem ID 0x0012, or by the
   companion RF identifier (CNVr)?

This series builds on Chandrashekar Devegowda's earlier work [1]. The
driver now uses a single state machine to coordinate setup, reset and
suspend. Only the recovery history and the next setup action need to
survive a reprobe. The HCI core changes from the earlier series are
independent and are left out here.

Patch 1 centralizes reset admission and gives the reset worker a
lifetime independent of the driver binding.

Patch 2 implements the handshake. After a function level reset (FLR),
setup stops in the bootloader and replays the Intel soft reset with the
cached boot address. The driver waits for the GP1 mailbox response and
boot stage zero before issuing the final FLR. If the handshake fails,
the driver falls back to PLDR.

Patch 3 adds support for WiFi-initiated requests and enables TOP reset
on PEP controllers from SCP2 onwards, except BZRIW. A WiFi request takes
precedence over a queued Bluetooth-only reset.

Patch 4 adds the btintel_pcie_reset KUnit suite. It uses simulated PCI
and firmware responses to run 96 cases. The three parameterized tests
list their individual cases in parentheses below.

Setup, WiFi coordination and TX:
  btintel_test_wifi_setup
  btintel_test_setup_contention
  btintel_test_wifi_preempts_complete
  btintel_test_retry_wifi
  btintel_test_masked_split
  btintel_test_wifi_budget
  btintel_test_setup_failure
  btintel_test_download_reset_failure
  btintel_test_early_wifi
  btintel_test_setup_exception
  btintel_test_wifi_preempts_flr
  btintel_test_latched_wifi
  btintel_test_late_wifi
  btintel_test_blocked_tx
  btintel_test_wifi_ownership

Firmware, boot mapping and ROM RX:
  btintel_test_boot_address
  btintel_test_early_variant
  btintel_test_version_tlv
  btintel_test_image_guard
  btintel_test_boot_mapping
  btintel_test_gp0
  btintel_test_rom_ring
  btintel_test_late_rx

Mailbox and TOP handshake:
  btintel_test_split_reply
  btintel_test_d3_gp1
  btintel_test_unmask_gp1
  btintel_test_split_restore
  btintel_test_fragment_timeout
  btintel_test_fragment_abort
  btintel_test_role_switch
  btintel_test_terminal_nack
  btintel_test_handshake
    (ack, nack, unknown, no_reply, stage_timeout, command_failure,
     remove, wifi)

Reset eligibility, retry limits, fallback and reprobe:
  btintel_test_variant
  btintel_test_budget
  btintel_test_unbudgeted_reset
  btintel_test_vendor_reset
  btintel_test_post_top_budget
  btintel_test_post_top_exception
  btintel_test_rejected_owner
  btintel_test_delayed_exception
  btintel_test_expired_exception
  btintel_test_persistent_exception
  btintel_test_attempt
    (prepare, complete, unbound, probe_failed, first_flr_failed,
     final_flr_failed, unsupported, both_failed, busy_flr, busy_pldr)
  btintel_test_removing
  btintel_test_remove_flr
  btintel_test_remove_pldr
  btintel_test_revoked_worker
  btintel_test_deferred_bind

Suspend and resume:
  btintel_test_suspend
  btintel_test_power_on
  btintel_test_power_loss
  btintel_test_vendor_power_loss
  btintel_test_vendor_resume_failure
  btintel_test_thaw
  btintel_test_abort_suspend
  btintel_test_abort_wifi
  btintel_test_abort_hwexp
  btintel_test_abort_lost_fw
  btintel_test_rfkill_locking
  btintel_test_resume_lost_fw
  btintel_test_resume_hwexp
  btintel_test_thaw_hwexp
  btintel_test_unmask_hwexp
  btintel_test_quiesced_suspend

MSI-X restoration, exception dumps and HCI error delivery:
  btintel_test_stage
    (rom, iml, operational, lost_firmware, bar_unavailable, halted,
     d3, locked)
  btintel_test_latched_exception
  btintel_test_gp1_only
  btintel_test_inaccessible_irq
  btintel_test_dump_tlv
  btintel_test_truncated_dump
  btintel_test_unreadable_dump
  btintel_test_exception_wait
  btintel_test_hci_delivery

As coverage grows, I expect to organize the tests into the following
suites under the same Kconfig option:

  btintel_pcie_reset      TOP reset and recovery (this series)
  btintel_pcie_firmware   Firmware parsing, download and boot
  btintel_pcie_transport  TX and RX rings, DMA and interrupt handling
  btintel_pcie_coredump   Dump collection and exception reporting
  btintel_pcie_power      Power transitions, suspend and resume

Patch 4 also documents the mock controller and explains why the reset
worker runs in the KUnit test task. See:

  Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst

To run the current suite without a controller:

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
    --kunitconfig=drivers/bluetooth/tests

Each patch was build-tested with W=1. All 96 KUnit cases passed on
x86_64 under QEMU with lockdep enabled. Hardware testing will follow
review.

OpenCode assisted with the redesign, implementation and testing. Prior
Sashiko reviews informed the regression cases.

[1] https://lore.kernel.org/linux-bluetooth/20261216155858.102529-1-luiz.dentz@gmail.com/

v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

Luiz Augusto von Dentz (4):
  Bluetooth: btintel_pcie: Centralize reset admission and lifetime
  Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
  Bluetooth: btintel_pcie: Coordinate TOP reset requests with WiFi
  Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery

 .../device_drivers/bluetooth/btintel_pcie.rst |  107 +
 .../device_drivers/bluetooth/index.rst        |    9 +
 .../networking/device_drivers/index.rst       |    1 +
 MAINTAINERS                                   |    1 +
 drivers/bluetooth/Kconfig                     |   12 +
 drivers/bluetooth/btintel.c                   |    6 +
 drivers/bluetooth/btintel_pcie.c              | 1448 +++++++++----
 drivers/bluetooth/btintel_pcie.h              |   39 +-
 drivers/bluetooth/tests/.kunitconfig          |    8 +
 drivers/bluetooth/tests/btintel_pcie_kunit.c  | 1804 +++++++++++++++++
 10 files changed, 3066 insertions(+), 369 deletions(-)
 create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
 create mode 100644 Documentation/networking/device_drivers/bluetooth/index.rst
 create mode 100644 drivers/bluetooth/tests/.kunitconfig
 create mode 100644 drivers/bluetooth/tests/btintel_pcie_kunit.c


base-commit: a2de9855e7e084af700dfe0bd21e2d265ab7d014
-- 
2.56.1

