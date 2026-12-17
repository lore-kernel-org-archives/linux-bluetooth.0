Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474813;
	b=1kVCxuHRwCNmM1j3Z4PBuakX9mnms74/mNeXC1QEaGte5XLcZ846PBamyphuHLtIcsnA
	 ei0BjJ+zWwakZT0aGD8QvP5QCrFYpAuKBJmPT9tJijEVYB2OcTDbu0LxE2zRitafMZDlz
	 21ZAYmVzOLeR82q0V4ol3EQVzeWymOO272mlrEKxM4FEt8jA+W373hzSsfv6ZSKLT5WWm
	 sWJm6cad2CgkBwFU7OFiMvQXa9qSOSwohdQkkCMocnajky2rvfovG3b4QZFb89PAtTya5
	 +uJixWMFY6wdh2PwpqfQXfOTDbw8reoAwWIc2wujZTL3mBJp/DTtoDNT/5CTNoOEEPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bkefeNVC36dcpgV8TIycZg3V9NoL5lSZkEKy5VMfFjg=;
	b=isyFtacdjxEJtOKvrD7tU4YDYldpY95mBGezdFrPr77zo8BvmsxNYwI3LouLiuy58gCw
	 TkrrysmEp3wpP3vL0gOOqs7nrXyptb/ABmFIz7AX97Aqu6GYLL93/I7RvycisNEcSLmWQ
	 +A1aaLtKM4f67hdLrDvLm/DM/7YnjOyCw5i0qlZl7Sv4Uwdgcc+4ngc0QdqtsUl3SzxjO
	 cO4Mddoa9GI22ixdBAb8CvRU+Q7/lmULazWXJJ0NxELyvZ4ArtcHXTRSdPOMqIWbMd4dK
	 FWd4jMxbx+RdZfd6+CnBv/iInAKLxlmF1MMEm8DffuiJj31AXiunymQYt/vyeboIn5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OX18y3Vy;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39167606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 02:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39167606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OX18y3Vy
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso31564241.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 18:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474812; x=1798079612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkefeNVC36dcpgV8TIycZg3V9NoL5lSZkEKy5VMfFjg=;
        b=OX18y3VyC4orSVDIxl0cNntnvnkOVP4IP5B0NrN8OQDqPUBC7qc+VJLqsr8SwQ+joD
         77phRKS3hR/5MILco6PTejpHx1oi0PAQnqolkTOCxqZgHSOO1cpMpagZeGj3WWcvLFid
         0WzazPykzydet7oi8W0ZpYoPW2n9f512evqkcQdx+o2OG4gw+GmcESeWc+mMltoTISQg
         6qIK/FtVNB1jQFZQ7w/AZB1AGf3LfJ8Oa46tXCNZOdnQqwKjRtya/agPTeD6IndHLUFw
         LbL1Wzvzjhzlpz/8eA3Xfor/s5XIbs1SGm/xVbLnfZf5I+ah9n+XWgw7v9nHW2lvEHQk
         SpKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474812; x=1798079612;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bkefeNVC36dcpgV8TIycZg3V9NoL5lSZkEKy5VMfFjg=;
        b=oX1gYXvmWqVX+WoL+40Yw+weOj0AFqD7hzp4+3y9lnpwrt1VqJV/ESpqdT36lL3uQs
         KnvGdxjKzbripIi1qHrLbuB5DfemcEvhrFsuJJTid7XncLq3oknmFasnCLWvh91XmJrt
         VAbd/9ceZ5K4TWnhO54MYOzYsQ0Y3zwJoga7OVLQruyBwzRyt0Y3+bz6lkYSZSymxDCg
         qnt8YF1C3quiwiBMPxqvgOKi2B9LZOKdhdPgxperTFFEoSTQEneyTaMcK0HyoS3ZX+ck
         K7HVYBNvpET5OSBJW8/iYTQnlR/pU0kHtXgriCIQP7VvRIKiHH11ocj/MeJJMIh1GS7t
         F6yA==
X-Gm-Message-State: AB4q+uHqdY/v1eTzQe7V47989L6jkqtL4xWBRe163/uwLL5aHjyV5Odt
	XEczpEPWvaj15TxseYOggAoZ49txT1L3rb463uDtWAuQlkVYQo7fhA7LPg2VtZFQ5AY=
X-Gm-Gg: AZFdTZctfAHw9Uap34KicDfkUee6Hc/kByAERYostZx4hlSSb6g+Eb4XaibpV3CJ6i6
	4Gz4oB27ERzDZrqZfMaybSOZCrUENkNNpL+9/YmStN4sWNNp8aPIZPHbrgckbzV1vEPBsEHsYRX
	ZWOMkgiKiVRgkty5WWEjSDpXuz73Oo9LmcykJJa7w0IWVSLS/sfMUSKt1mBP3e/MPdfEvyPJUlt
	NKotCCMLzFsLmNqM4owi/PgdCaXB8GU8xqwMVEALlWWIVuOubaPMU7hxpb4Mbwvug3hj2WiTgIR
	ojc2onczS2h9b7UURJGCFcgDVBDhwV3QAmxqKIrWNynE9/2Pn1DbachbS7xgxZ4YZ8qAAiCbka5
	Db99akCu4i5ZGp1SFLFCkYKHWCld3aevdK5Gi6DnZuXtXFAwcCE1T9hB3ekCLR+OtTbFw/aKE87
	d8GLmKBA6hnVnvgLc+gNMMkwGSuGbb1JuOeJdFW2/9lx4aFgIzB5tIaA+CondKFYIpWcXEKzF9d
	aZNO3RY++nuZRYDyJOtenwKitrGC6keXBFqkbgT5I2Xg3qFS5+T6D58uY3YU28e8ADYwqDzsMxN
	twMVsve6OB0ESlK7zW6eTzvrm3IHB6/qXzJR/M5F9ooiGvRO/GJNxeVbVjBy7wvEqGoLbjq+R/s
	f5fxo77B7jwacqsSQAfhWSTTHTKo3a7qWbNcUj6NujioRgRiVzN/YlAeM8UroNJs8Sau0BGI2bX
	83txRy9SvekkCU1BgQ9V+2GA==
X-Received: by 2002:a05:6102:f8d:b0:7c3:9464:efaa with SMTP id ada2fe7eead31-7dd6bfe9a4amr112226137.2.1797474812022;
        Wed, 16 Dec 2026 18:33:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc052e12dsm2242395137.2.2026.12.16.18.33.30
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:33:31 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 0/5] Bluetooth: btintel_pcie: Add TOP silent reset
Date: Wed, 16 Dec 2026 21:33:16 -0500
Message-ID: <20261217023321.504760-1-luiz.dentz@gmail.com>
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
lifetime independent of the driver binding. Patch 2 retains
Chandrashekar's btintel hooks.

Patch 3 implements the handshake. After a function level reset (FLR),
setup stops in the bootloader and replays the Intel soft reset with the
cached boot address. The driver waits for the GP1 mailbox response and
boot stage zero before issuing the final FLR. If the handshake fails,
the driver falls back to PLDR.

Patch 4 adds support for WiFi-initiated requests and enables TOP reset
on PEP controllers from SCP2 onwards, except BZRIW. A WiFi request takes
precedence over a queued Bluetooth-only reset.

Patch 5 adds the btintel_pcie_reset KUnit suite. It uses simulated PCI
and firmware responses to run 75 cases. The three parameterized tests
list their individual cases in parentheses below.

Setup, WiFi coordination and TX:
  btintel_test_wifi_setup
  btintel_test_retry_wifi
  btintel_test_masked_split
  btintel_test_wifi_budget
  btintel_test_setup_failure
  btintel_test_early_wifi
  btintel_test_setup_exception
  btintel_test_wifi_preempts_flr
  btintel_test_latched_wifi
  btintel_test_late_wifi
  btintel_test_blocked_tx
  btintel_test_wifi_ownership

Firmware, boot mapping and ROM RX:
  btintel_test_boot_address
  btintel_test_version_tlv
  btintel_test_image_guard
  btintel_test_boot_mapping
  btintel_test_gp0
  btintel_test_rom_ring
  btintel_test_late_rx

Mailbox and TOP handshake:
  btintel_test_split_reply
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
  btintel_test_thaw
  btintel_test_abort_suspend
  btintel_test_abort_wifi
  btintel_test_abort_hwexp
  btintel_test_abort_lost_fw
  btintel_test_rfkill_locking
  btintel_test_resume_lost_fw

MSI-X restoration, exception dumps and HCI error delivery:
  btintel_test_stage
    (rom, iml, operational, lost_firmware, bar_unavailable, halted,
     d3, locked)
  btintel_test_latched_exception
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

Patch 5 also documents the mock controller and explains why the reset
worker runs in the KUnit test task. See:

  Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst

To run the current suite without a controller:

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
    --kunitconfig=drivers/bluetooth/tests

Each patch was build-tested with W=1. All 75 KUnit cases passed on
x86_64 under QEMU with lockdep enabled. Hardware testing will follow
review.

OpenCode assisted with the redesign, implementation and testing. Prior
Sashiko reviews informed the regression cases.

[1] https://lore.kernel.org/linux-bluetooth/20261216155858.102529-1-luiz.dentz@gmail.com/

v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

Chandrashekar Devegowda (1):
  Bluetooth: btintel: Add TOP silent reset hooks

Luiz Augusto von Dentz (4):
  Bluetooth: btintel_pcie: Centralize reset admission and lifetime
  Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
  Bluetooth: btintel_pcie: Coordinate TOP reset requests with WiFi
  Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery

 .../device_drivers/bluetooth/btintel_pcie.rst |  107 ++
 .../device_drivers/bluetooth/index.rst        |    9 +
 .../networking/device_drivers/index.rst       |    1 +
 MAINTAINERS                                   |    1 +
 drivers/bluetooth/Kconfig                     |   12 +
 drivers/bluetooth/btintel.c                   |   35 +
 drivers/bluetooth/btintel.h                   |    2 +
 drivers/bluetooth/btintel_pcie.c              | 1257 +++++++++++----
 drivers/bluetooth/btintel_pcie.h              |   39 +-
 drivers/bluetooth/tests/.kunitconfig          |    8 +
 drivers/bluetooth/tests/btintel_pcie_kunit.c  | 1421 +++++++++++++++++
 11 files changed, 2556 insertions(+), 336 deletions(-)
 create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
 create mode 100644 Documentation/networking/device_drivers/bluetooth/index.rst
 create mode 100644 drivers/bluetooth/tests/.kunitconfig
 create mode 100644 drivers/bluetooth/tests/btintel_pcie_kunit.c


base-commit: 66a149cbae2955c5d320c4e73a795feeb8ec2480
-- 
2.56.1

