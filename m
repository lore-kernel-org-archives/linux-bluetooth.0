Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524218;
	b=Lz9NP6ZxhAT+PJiy8FgyPo5ds55Mz/3ywUjZGWtRQQ0tnRneXfaFSUTS/BsMpzh8tnhy
	 MZC+VRlY9JPWwzBL5cD/EkG5hCU6c8HmrIp+8foAkACl/6QC4eHaWge/1mp5xDJyMPIPB
	 A2M0kna4GueBbAu7wYMCqkinsH1gX8T8b55rglpbAq6X18j5i1Ajit8xTzxSOrRtum6Z/
	 iWHbp0KO0V+1AvUfv5axIPzW/id4SDqmB6QF8ACYmEWmNRAyv6Fy2YIJYkCL3BsSrA65t
	 mMLKc9frvXBdJXtutKAuko1Z0Jh/aKXSFNcrPTlzqb+U1G+YzTR0drGYC30cYtAXJCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/QzVjSPRxrG9zqhEpAYOlCZMyEESC2rZOQzpNhDEFCw=;
	b=vha5/ieCDtcT5rjATsbsToxQEvuapGxSTVMMpX1DlM0+Ujcxp1z6IsWAB+MWtD+MvfNH
	 SshkczW5QjVu5Qphv6EDRRc9A8danOdZzOE2yntr4mQ0RmYxoPbhZ69b8bXSeNCHWSLM0
	 JYewgs3HRK/LkEs0Pno89mMrjo9+7IceuyZxweKEJuD90Nulkx6VyQbXQps17wxbU7px2
	 6zi85ZhPFzABYqqDmOS95iz87VRsPGOQBJGPF6CG2jj6lMaw/atJsPnGkBZ865nAjFPw7
	 KUmiI3hBm5gz/FAmYnS/SK/zzpdxEdsWaRUqCEGYdUmU2nhDP/9LUvJ5A7WmuOwFhwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HRq/0ng1";
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC8F606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRq/0ng1
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f1c79c8644so115938e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524217; x=1798129017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QzVjSPRxrG9zqhEpAYOlCZMyEESC2rZOQzpNhDEFCw=;
        b=HRq/0ng1SNuYJ93hXfqJ4vhmE8yf1B3qUBmKEQIzp76SlT1pKMnnkTqTpvMvmHByyO
         Rhl6fu6hULsBM01LZmHchfQ9h5Gkb9z81z8cI4p7odFf7+QAoP5h8bSLZWVT2s4c10vn
         KVumT/D3/r3UjLEIDtHHW4ji10ao/kV6IFdQTsiUUfBpFxFsZEfiRNlpRiJGcJQNlcYI
         1oFOpk1fvFLKLnrBrKhwQ5wfGigknd/3xnqVPNi+JlPPymTHJAkE7tT4IB9pj7xPk57R
         750qB5NFXueR5HMDsjVq4FQu/RyBeGI/TZjTa7XneowsdtE90iTtBilQH3EFlm2a4wFA
         M5Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524217; x=1798129017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/QzVjSPRxrG9zqhEpAYOlCZMyEESC2rZOQzpNhDEFCw=;
        b=sB3ij5xu6qrH77Qg2hVhc9ABozApDhAyf8HpC8dz+pDFqMIyZMLQBGm91nEjc1iSPh
         RG9xgk0awu0Yqmxns7LoyFUnHZZsOmHIzT7JA/8DqbRz2QgS7hBExJsSIKi+a14tgHDG
         LJr2ycJsFKnBM1zG0QAkJIUAcRxdchRmH2nrWeefLnWZKbVf/msIfzVyS9Sr2d6lHx81
         80riYBuc79JURqb09smdIi1SugsXHKkSivbIvdkMdS6Bq3YyDvYcPfJVmeWi/FoRV4bD
         GVnzvkweGWF+/XsDo7HKoAcWQ9syyDOQHB7n0oAdeXlb6LEr1XwgYNsfROFKVWLs35+n
         g4mg==
X-Gm-Message-State: AB4q+uEeeKXovQWXgEr8HAaiFTYb5byGa9Mfu4AJHYPRJFLDkMugTjnd
	3mfzRdtpODxFsTT8cmqvsW7mCkbltBeIk7xS6ZbljEUqHcCOKyQnLgghflBf2dIKSqQ=
X-Gm-Gg: AZFdTZdyfoBH34myVnE2PyXRIaq7Pbr61Hk2a0Hm5ghTZv6W0rvXXJrz7q/W61s2Gqp
	Ie6iZ1X5d3wlpNqlbJZLhsUWnedx/Cguoo3j0ByW4hFFEs98BBQgusetaHbyG9Ki85mFYtIY5uR
	opel3PcdS9vC9n76Vs9B6NF2bXyRopNjpE1ddp5wp6aEE7cnjR8F55UKx35GjFre4Rb7zz8wekn
	/eYE9FP1x7x4mae1Wq3fwHaCsCUbmHwRyrCt+IezPQsY/EVkEgWNMNy9VPhTTzQaCznlcxMbG3j
	QsYInik3SbAgdizrsGqiPfuW3Y0L8ZzODRDUdWH0BxmEYhWbuCJHMnT1M35++vJ4y06AsJ5qg1X
	4YgJBmcAAEYKRDtEqN5IbLxzxfhHII047tijwB3ZpYdH9HJwscDCtB33NFHRzzC+2UALePDByzb
	sLa5Lmu0y0eSFCuUJPUL2YgF8Cr/IPIaW9M3D6sv2fwQOqtqn+8FpbfZGpicz4RGUMmPcD1rXHm
	HNAnQg747l0SxLg1jCUj0X4XfAFMsoJUToxhrPwqUq4dS5kCsy4DVgCyARNq+MAgRCER3hkyyFK
	X9iP8I/BkJnC1DCGuXI3SRTEa5sXhoUpVGWhyVvxCZX8r9BocrwiurFtXvDc6i2x2ptsE1/Zzd6
	GAnWjgZb7ZnasKX3m93GG6TKrWOwfL4F1rrEGbC6r7RuHyv9nufljMuG1W4+nmBpUIFN82D11D7
	DQFkoJ3C8PXNOHIWg1U278KQ==
X-Received: by 2002:a05:6122:894:b0:5f0:4b06:4c5e with SMTP id 71dfb90a1353d-5f1bf8fd13cmr1303209e0c.0.1797524217267;
        Thu, 17 Dec 2026 08:16:57 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a18b5dc791sm1239406241.4.2026.12.17.08.16.56
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:16:56 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v3 0/4] Bluetooth: btintel_pcie: Add TOP silent reset
Date: Thu, 17 Dec 2026 11:16:43 -0500
Message-ID: <20261217161647.753254-1-luiz.dentz@gmail.com>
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
and firmware responses to run 86 cases. The three parameterized tests
list their individual cases in parentheses below.

Setup, WiFi coordination and TX:
  btintel_test_wifi_setup
  btintel_test_setup_contention
  btintel_test_wifi_preempts_complete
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
  btintel_test_early_variant
  btintel_test_version_tlv
  btintel_test_image_guard
  btintel_test_boot_mapping
  btintel_test_gp0
  btintel_test_rom_ring
  btintel_test_late_rx

Mailbox and TOP handshake:
  btintel_test_split_reply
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
  btintel_test_resume_hwexp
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

Each patch was build-tested with W=1. All 86 KUnit cases passed on
x86_64 under QEMU with lockdep enabled. Hardware testing will follow
review.

OpenCode assisted with the redesign, implementation and testing. Prior
Sashiko reviews informed the regression cases.

[1] https://lore.kernel.org/linux-bluetooth/20261216155858.102529-1-luiz.dentz@gmail.com/

v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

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
 drivers/bluetooth/btintel.c                   |    6 +
 drivers/bluetooth/btintel_pcie.c              | 1345 ++++++++++----
 drivers/bluetooth/btintel_pcie.h              |   39 +-
 drivers/bluetooth/tests/.kunitconfig          |    8 +
 drivers/bluetooth/tests/btintel_pcie_kunit.c  | 1617 +++++++++++++++++
 10 files changed, 2793 insertions(+), 352 deletions(-)
 create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
 create mode 100644 Documentation/networking/device_drivers/bluetooth/index.rst
 create mode 100644 drivers/bluetooth/tests/.kunitconfig
 create mode 100644 drivers/bluetooth/tests/btintel_pcie_kunit.c


base-commit: e2f15cb01d5e00156887231fad2f176cf69a6f19
-- 
2.56.1

