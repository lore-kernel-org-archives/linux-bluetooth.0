Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451835;
	b=qJeFGNrrS71eJ5YVlUSE8URK4W6nl3ASYnraMlFuN5G5CskuMWohAX2Kks6aBqEUFa61
	 KpG65uFD9Fr7qDd8OMhfZs0JRSoi4tlZu77fRzGgHt+ejLi4Ln0YuhYzGrLO0d+WszgO8
	 xf6xgbKxnYeZIcbNN+xmGcOFUmytucScNIuMwDCywlCJLuNs9Sw1lXon6UnsZsBioGiid
	 Jpv1tuHHNo/ide+5F/YrpktCsnuexlynqcupOwhEK4E+WwLunuwWmmUJb4kfgio8wwCpm
	 iwcCQF+x8FTlbWGD3FLZlaug5D3uc2KLDGsERohjzjsmD1+ezRsdUTWh8bCDdkAFu5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5IvFnbH6qJb1utO9hYgpDfpeIpHVsZfANMwqTDRqZaQ=;
	b=g97cotOx4sccMvd8VCIVHhfCDhRnowWk1W0IGe58jhmicf4dTj8ME6laoRY2GCJxBkgN
	 /ZtuTL9GAUCl3MCvTEV2EMqjYLrKE20O4XkvWGZXvftr56TkK2fghmZTNgyGMmoFXkz6p
	 Tdb0/LecqwLDIfNDAQJHahug7936q+N8EMAzMc8HUIHNpo7fEKzr4AW7WzgzTmK2hPhYf
	 RfaBWVIife6/sofYRhkgYhEeqt8zQ+8lTB3acZMOufH1BR3YDiy8mBujqCgL60Ewu7EDf
	 zQTmCCWg6YMKzF9ragVY4a1W152D4nA0TBsoZ1MLPlGhcp7bXvUKXwQQVDCdzisUjtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcUrPrvM;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962C2606A697
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 20:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962C2606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcUrPrvM
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0462fc534so1275158e0c.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 12:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451833; x=1798056633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5IvFnbH6qJb1utO9hYgpDfpeIpHVsZfANMwqTDRqZaQ=;
        b=GcUrPrvMxfYA2wh9ypJtf3LlN+KvboLyfHN3O1gYyxBNA3ZbU88nj5LnqzVlLFSeTR
         U2d0nGNxAvZyZdbhz5B5PV3FB4Tb3TQTIJDVX4InoYQhnIYI8+kd7o0jEYWLYyQj7gcZ
         oq5gT8B6KmtQ8jlvfZozsgcpRON3eROMhb6YxGKpGq9MWB49ZQbaNqjfy1yiAMeOtkV7
         /tUkK4+NEzPfAOFKfyUduTsptj2SLI9t50iH7b66R+0AaYhkWxeK18jPyHtUeg3D+jM3
         wUWHJw20cofJjDU4Nwcb02CYfC7qPDVvuoj5wQlZTinoDOTslpdfm4xjsZQFimL7OcYW
         fNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451833; x=1798056633;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5IvFnbH6qJb1utO9hYgpDfpeIpHVsZfANMwqTDRqZaQ=;
        b=y2AGC6bApHwsj9nLDnScmsQoTXkQ+8Z0PTtFf8QOywUNHrKJtOlsMcP6xqGU588lhJ
         FwXoa81RGv4mYFgZOjEj+tav9D2rwAPFF2EHnyBnJNH8u18JAAX0j3qyccTaI/fQ/+92
         pAYl50KWigJql7kEp6CtEPuXD5tA8gKbLgPQvehMoQ7ugCukkMZMzDm1j4VFEBLcBLzc
         xSAyIWovrdS59m5Q2UZX9hAJnSW6KW/0fe4s4w3SarzDIeeqb3EJeac/Eov9SbXo9SNQ
         XqHAT7XocchQAgyvnKvrXIBom4JKT1s1zTl+u6JmauFJB0xHpihwhEIYXTIjuZ+YvsAx
         Gv9Q==
X-Gm-Message-State: AB4q+uGUs8TKmzddPxwQ0kL/B4qaVINXQtsTPZqCvxOSfWAZTbcrVUBr
	UBxR7dya5o4GEu+eLxCU49l6F8wcFinsZYyGlGlsQ51gZ14/l0AFi8md4RZDss8z
X-Gm-Gg: AZFdTZcELly7+eH9CLtPNHAutubBMmS5LUJcWQwP17091CDY9E7/B+/Gar4dzQDJpM/
	BHWuK9FWnCugzTBUBwwJUGzq7EzUV6WbECQnjCFzQ0HZK2RrnEIgNo/lMkgyILifkVeYdKutNGe
	ZZNW/Q862ue2KHErdjy5ElME8ZkzpBkhTB4LWrvvgfUIyMPGxCysBgryDUFswD4o5iKFCzIusdA
	X1pvWFEP2A4vO2rUx9l2wlqGwlO0gi+bkGgAkrdZ/u3P0M+UZGqP5bsz5///3eriBbyxV/q928U
	1uq7b4X4IQ5+YPSY12j07EmM0ERMUkP0aajGIXRrUFtAJo0oJgyCQUcpy2eOdmJ+ed+U7Txlsur
	TA9Sy6PL/f1mB3TYKH3KoFqHeVxcNS3p0n5QZNW2hwulsT1UcfPzTihrq3T7vE7f5MFNMbgz0k/
	s8127FUixR7EVwamweUUVxsEpaJ6KOJpJeFXOitFeGqSvMmeXCb3YDpBeiw3NlMi+2J3nqB20r+
	acDYSo6w818+yZxWDAGQGQ10g2FK0LJt2jdzX5anvs4jLv/2hi+zB0YXVQVk0ap07QXlkrcVun2
	PDkYFodIDEi5K7N1ywWE0c9dC9ySgoIOsHbBKe23VzBYE8dHF4cyLvh9ybxvA1cvTsZECr9N+wv
	yOHovskpKKsM9pPNDQMfV9WLt0pwX3ra3WdxOpiV0Ig1pdq+7wzazOq4w/KCsQ0USiNu4zg9Xor
	3f
X-Received: by 2002:a05:6122:8b06:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1ab6d3977mr2184491e0c.22.1797451833473;
        Wed, 16 Dec 2026 12:10:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b4ca7bbasm626841e0c.9.2026.12.16.12.10.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:10:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1 0/6] Bluetooth: btintel_pcie: Add TOP silent reset
Date: Wed, 16 Dec 2026 15:10:20 -0500
Message-ID: <20261216201026.345685-1-luiz.dentz@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Intel PCIe Bluetooth controllers currently request a product level reset
(PLDR) for hardware error 0x13. This also resets the WiFi function. On
supported controllers, a TOP silent reset lets Bluetooth recover without
unbinding the WiFi driver.

This series builds on Chandrashekar Devegowda's earlier work [1]. I'm
starting at v1 because the PCIe recovery code has been redesigned. The
driver now uses a single state machine to coordinate setup, reset and
suspend. Only the recovery history and the next setup action need to
survive a reprobe. The HCI core changes from the earlier series are
independent and are left out here.

Patches 1 and 2 fix failure handling for the existing PCI reset paths
and give the reset worker a lifetime independent of the driver binding.
Patch 3 retains Chandrashekar's btintel hooks.

Patch 4 implements the handshake. After a function level reset (FLR),
setup stops in the bootloader and replays the Intel soft reset with the
cached boot address. The driver waits for the GP1 mailbox response and
boot stage zero before issuing the final FLR. If the handshake fails,
the driver falls back to PLDR.

Patch 5 adds support for WiFi-initiated requests and enables TOP reset
on PEP controllers from SCP2 onwards, except BZRIW. A WiFi request takes
precedence over a queued Bluetooth-only reset.

Patch 6 adds the btintel_pcie_reset KUnit suite. It uses simulated PCI
and firmware responses to run 62 cases. The three parameterized tests
list their individual cases in parentheses below.

Setup, WiFi coordination and TX:
  btintel_test_wifi_setup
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
  btintel_test_post_top_budget
  btintel_test_persistent_exception
  btintel_test_attempt
    (prepare, complete, unbound, probe_failed, first_flr_failed,
     final_flr_failed, unsupported, both_failed, busy_flr, busy_pldr)
  btintel_test_removing
  btintel_test_revoked_worker
  btintel_test_deferred_bind

Suspend and resume:
  btintel_test_suspend
  btintel_test_power_on
  btintel_test_power_loss
  btintel_test_thaw
  btintel_test_abort_suspend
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

Patch 6 also documents the mock controller and explains why the reset
worker runs in the KUnit test task. See:

  Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst

To run the current suite without a controller:

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
    --kunitconfig=drivers/bluetooth/tests

Each patch was build-tested with W=1. All KUnit cases passed under
QEMU on x86_64. Hardware testing is still pending. Testing with WiFi
active during recovery would be particularly helpful.

OpenCode assisted with the redesign, implementation and testing. Prior
Sashiko reviews informed the regression cases.

[1] https://lore.kernel.org/linux-bluetooth/20261216155858.102529-1-luiz.dentz@gmail.com/

Chandrashekar Devegowda (1):
  Bluetooth: btintel: Add TOP silent reset hooks

Luiz Augusto von Dentz (5):
  Bluetooth: btintel_pcie: Restore the controller after failed PCI
    resets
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
 drivers/bluetooth/btintel_pcie.c              | 1304 +++++++++++++----
 drivers/bluetooth/btintel_pcie.h              |   40 +-
 drivers/bluetooth/tests/.kunitconfig          |    8 +
 drivers/bluetooth/tests/btintel_pcie_kunit.c  | 1197 +++++++++++++++
 11 files changed, 2404 insertions(+), 312 deletions(-)
 create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst
 create mode 100644 Documentation/networking/device_drivers/bluetooth/index.rst
 create mode 100644 drivers/bluetooth/tests/.kunitconfig
 create mode 100644 drivers/bluetooth/tests/btintel_pcie_kunit.c


base-commit: d01a7af308a4190533103debd3ac7604c3189018
-- 
2.56.1

