Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540299;
	b=ouy83yANg2ovXJuVE6gZXzi0My3/8nGzHALBRSpXCAr/vVFeOs+R8Rk3V36JaHyieDJB
	 X7dbB8spbZ4dMEwS7amK5UnEan4ucmZ8QhE9+hubcruuZoMMp59N1ryWzUZzTzdIEqyDY
	 eDrGzx+gscqVABhiTewmEv2xGeUKs1kLN3XQd/LSG/iEgfWm7m2PduDc6dSjis4pl87Cd
	 C5E2b6rJCjgc87MpO0cfK7vkHQZ1DGfw+sG3y2gphcuqCK8nw2pay23TyU+MX2prjp7uT
	 nS9tNPhF9Ive4Lsb/tRa07Ii0aXtCXviS84dNccQBvaqcd8YkTVfCPQGQW84j8bpR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XuXjHhm50AvrNj6qBeEHI+BtM1+fB9eWFytXMMBx6OA=;
	b=MWwnWvdbCxGmIDFFxpaIfiJw+Zrdziz8xqSceuSe5BaAxFIWTwDz4GWWhJc0LQFhyXcM
	 NlvqaBKTHnXDbYDMgesLUJEc2JdkLR5oO1fRYDeoFGVimx1S3TS1rUL+WB/TSPogtb3Yl
	 Y65vAQXyQXrEddNcOf6DCBUOX4/zcRpLYMPxJUKYL0loAB9g9dQTsF7zM+cqElxEE6G26
	 W7rrEcfeh++dFcsqvEJSAJ97ZJVuOHOCj+Hj8zY7XZPJCFqe0xdm1V2cTgQxPioFspSZ9
	 7dB/mue9p7P1bl9Rc3OyRITe0fq2i/irIHUv2MpJwuW1MhIjUS0ZYxjCfVtQlCLNjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDEwBJkG;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105DD606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 20:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105DD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDEwBJkG
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f19b562441so659761e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 12:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540298; x=1798145098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XuXjHhm50AvrNj6qBeEHI+BtM1+fB9eWFytXMMBx6OA=;
        b=sDEwBJkGiHmZKsjFVrv1upgOWUsmZ+vbaGMEbp9r2DiklJRqw7Yan1kANoy8RrjdK1
         Ribbc1WqVtr8LZejWBeRZjO7kLBXErsifz4Or0i4aa0XkjvpnCnl4bwC0oY5HTZp9IUH
         DvEV0R6GkDikUKVGpG5ZutsyJt4PMmMZrjxwUPMpOtdwTgq9jY8Fwe9cr8ixC1//lOJ0
         OmNFSlyFMZg1+E5Ued6NpibmyNBnrszerDg7x8tE3VeHy7CMMej4r7UDUB02NVgeyeWp
         iceFEMzsy78Mw3v3kFZz1nWoXoHz62EplnmeZHpSRcT9277hV2/RFARMJBbuYBE7U2Az
         5BEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540298; x=1798145098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XuXjHhm50AvrNj6qBeEHI+BtM1+fB9eWFytXMMBx6OA=;
        b=Tta/z5DyqhkTM71L5vW/bGGTOKgzbchq0Ibq8XRDm6q0w9ondTxpudXYz/bWodOxt6
         OSFkFXvejZljJwoQt3prGpY+F2L0sJI2MeqR5hIih3zToBBMa/aj3Z4eeS3Me/Jap2Ui
         Uo/OG1fA6y/5Hzj0S2EBzHG6BH9Ca3+BIVGsZfyrIeW8yW+mv4wxR33bSNDgbq4vMuIg
         AczmPztld1D/9V9BkMTb0Z53Qkkdm5H+DoDS/+LxPa2N+dBhtrAtOK+SnqatgR4CWdAN
         iIh4Lboft8LsadUzG5gNi88wvPev0a0uxt9dtDo+qcVCWBNlbMmk+GvNcvtiP1ECaaAy
         cRuQ==
X-Gm-Message-State: AB4q+uGPGlmZpBaG6awGYgIK1yZ5fILzyrFISh4WGQCKBvL6CRY1H7Nw
	HHSuifyM5gQB0Gu/4HHB3Z+twyzjGxbI2DeH1ZrbVW7w2fbhT86TPmcYezN3GEidQcQ=
X-Gm-Gg: AZFdTZeFigb+JwH9KFbuaVEybStMDQXUz49n7hlwZsauziKT6olUT7aVyI00Vsh8j+Q
	OAe3KWpxG10oPFMh1dDKvM4aNY3RZFxXULckzsmqulOkhQuCQEQMp3RRajZNYeZiAjUIdQ+TTe4
	ty5MJTM8DHFe+rtWCUUQPE9F91GhPCkVk6zflqwIBu7XyQKwDS/WFt+1qjbmsVduV7RCeJZUlLQ
	mQjznbl4nvhBjpXrwyPpJsKDOyEtha64kLZIYLHwj+22T0B9wdzHVyXDgQc1cdBxcSxkEeRtvH8
	GlNWvBvUSqoGbqXNZCMZzqq52prByfwOuxx8+3j9ff2Tqagi0H/8Wsfu81NhCKi2rQXwaC0xAkW
	FWQp69H/Ru05tBahsECaa6mys5s0u+P3LAAgVrbQS54leCDhslTQ4Ox8xgPFsXyTEo9NoaBdCf7
	qcLt71PIslE1rPak50ruKEEaNUJqBsoAn8RxJMUl1CyTWCIzx8UyxPGQF8X/slqwvSTTsaauf1z
	JBWtMcBzJ7aSLe0LyCAsn+I/JFaZHkOobr6VSPbCljeE9CrHyBOgWwi8XUWc1kYd9DoOGquiqfO
	mJQFXe8jw3FoSdmV53Xhwv2hXcEicTyz4uf3Ja4kXdsdbF75qARATDWeeA90eqKLuidRCoRBCWA
	tWR+7QMmyRqcts2E9kEuZqFA4RWHxCQkAaSpBIpCzkPaMrWP9S8fzsW0oVMnjSKUou7VOSrPObS
	+1
X-Received: by 2002:a05:6122:489c:b0:5f0:38eb:654d with SMTP id 71dfb90a1353d-5f1bfb7f85bmr2008146e0c.18.1797540297902;
        Thu, 17 Dec 2026 12:44:57 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b3d7114fsm1671367e0c.3.2026.12.17.12.44.56
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:44:57 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v5 0/3] Bluetooth: btintel_pcie: Add TOP silent reset
Date: Thu, 17 Dec 2026 15:44:48 -0500
Message-ID: <20261217204451.1120604-1-luiz.dentz@gmail.com>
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

Changes in v5:
- Base the three patches directly on bluetooth-next at eaf13bbb92d9.
  Drop the generic recovery redesign. Use the existing worker, reset
  ownership bit and retry accounting. No extra post-TOP retry credit.
- Limit the KUnit suite to TOP and WiFi coordination (32 cases).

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

Questions for Intel reviewers (the first two choices are unchanged):

1. Should a WiFi TOP request (0x101) trigger PLDR, or should Bluetooth
   wait for WiFi to reset TOP and then reprobe only Bluetooth?
2. Should the driver select PeP by PCI subsystem ID 0x0012, or by the
   companion RF identifier (CNVr)?
3. Can other GP1 messages arrive between the two words of a TOP request?
4. Does unmasking a latched GP1 always generate a new MSI-X
   interrupt? The driver checks pending causes explicitly.

This builds on Chandrashekar Devegowda's earlier work [1]. The common
Intel firmware hooks are already in bluetooth-next.

Patch 1 passes a one-shot request across the first function level reset
(FLR). Setup stops at the bootloader and requests TOP with the cached
boot address. After GP1 and boot stage zero it queues the final FLR.
A failed handshake selects PLDR. These steps share one error budget.

Patch 2 enables this path on PeP from SCP2 onwards except BZRIW. WiFi
requests can supersede a queued FLR. A split mailbox message can hold
the PCI rescan lock for up to one reply interval (250 ms) in the reset
worker. This keeps PCI removal serialized while reading the mailbox.

Patch 3 includes the btintel_pcie_reset suite, configuration and
Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst.
Task-local KUnit stubs model firmware, registers and hardware resets.
A fixture queue observes dispatch. The test task runs the real worker
with a separate PCI reference so the stubs remain active.

Run from the kernel source root:

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
    --kunitconfig=drivers/bluetooth/tests \
    --kconfig_add CONFIG_DEBUG_KERNEL=y \
    --kconfig_add CONFIG_PROVE_LOCKING=y

All 32 cases passed in x86_64 QEMU with lockdep:

  btintel_test_preempt_prepare
  btintel_test_handoff
  btintel_test_cancelled_download
  btintel_test_new_header
  btintel_test_split_reply
  btintel_test_role_switch
  btintel_test_terminal_nack
  btintel_test_handshake
    (ack, nack, unknown, no_reply, stage_timeout,
     command_failure, remove, wifi)
  btintel_test_image_guard
  btintel_test_boot_address
  btintel_test_version_tlv
  btintel_test_boot_mapping
  btintel_test_gp0
  btintel_test_rom_ring
  btintel_test_exception_wait
  btintel_test_variant
  btintel_test_masked_split
  btintel_test_unmask_gp1
  btintel_test_split_restore
  btintel_test_wifi_setup
  btintel_test_early_wifi
  btintel_test_wifi_suspend
  btintel_test_fallback
  btintel_test_late_rx
  btintel_test_prepare_exception

Each patch built with W=1. Firmware parsing, transport rings, coredumps
and power transitions are candidates for broader driver suites. Physical
PCI reprobe, WiFi coexistence, interrupt timing, DMA and suspend/resume
still need hardware validation. OpenCode assisted with implementation
and testing.

[1] https://lore.kernel.org/linux-bluetooth/20261216155858.102529-1-luiz.dentz@gmail.com/

v4: https://lore.kernel.org/linux-bluetooth/20261217173421.918633-1-luiz.dentz@gmail.com/
v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

Luiz Augusto von Dentz (3):
  Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
  Bluetooth: btintel_pcie: Coordinate TOP reset requests with WiFi
  Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery

 .../device_drivers/bluetooth/btintel_pcie.rst |  39 +
 .../device_drivers/bluetooth/index.rst        |   9 +
 .../networking/device_drivers/index.rst       |   1 +
 MAINTAINERS                                   |   1 +
 drivers/bluetooth/Kconfig                     |  12 +
 drivers/bluetooth/btintel.c                   |   6 +
 drivers/bluetooth/btintel_pcie.c              | 501 +++++++++++-
 drivers/bluetooth/btintel_pcie.h              |  48 +-
 drivers/bluetooth/tests/.kunitconfig          |   8 +
 drivers/bluetooth/tests/btintel_pcie_kunit.c  | 743 ++++++++++++++++++
 10 files changed, 1338 insertions(+), 30 deletions(-)
 create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
 create mode 100644 Documentation/networking/device_drivers/bluetooth/index.rst
 create mode 100644 drivers/bluetooth/tests/.kunitconfig
 create mode 100644 drivers/bluetooth/tests/btintel_pcie_kunit.c


base-commit: eaf13bbb92d946ef0958202fdddc44febbfafd17
-- 
2.56.1

