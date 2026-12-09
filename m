Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836945;
	b=RJBuOeNNqAi2nxstYUVZb3SDHsPM7Tt7RP1xBpy9xBzMt4FLxgqaSESy+m5PxiEzIvVJ
	 bIhbrfeLGls7UspKBNZQ8Eu1x6PVbZWfZOtyaF5GN2aKJkmRc+BVbpgofvxd2eUCkXYFu
	 XeAuiwDvk4O45YnZMBVMFJurJNipSl/6H4Gog8HDBD8IN7OqR+E8mh2+YbJLUICTmHBqH
	 5ADw7KK6H2BkcsMZ6eSm1Ju5f3/6gSszrTmNRxmSSmhHdBmv8byS9l5NCHgSEanaKWtMQ
	 aE5hHkP6i7644sLc0P4l95dvi60VmBOngh7gOAkAmX4SSakbqd6BWsl1qJ/UFuSYe4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3U9UlXAobO6d/ASW+CvIg1uesJYYej2fWyQiCVLz97g=;
	b=ioZkHr/u1AntJcTAAIF5+z/Tl2qky7us8zDnFI4/kciEtoApi69i1gv/9zZo0rI2vIpo
	 FdyK/JK7HJcoqQxgcvSRm0NcSXzjlvKRREpyJnRO/Z8eFxNnw+l6H1AXM2ClQWpzHTj/1
	 4n3DTSrv/GZUFb9uMzUz20C1UyQcA4vxvmxwvoVtiYvvJlSch7q/lKmdcffas7vD5RHMo
	 AKbDWdKXDkNzwQFKFUhjOT15TepmXAcsePhDcLNAaCW1pbgtZtXX1f6U1vDdRLmpWRQFi
	 g1GXf0jnzE4uieWx4a10Jk+KTMxUb0ZSSPWWF8Rf1JNM2iVcMGalRKRd/tWojQ2mvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtVrFVHQ;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12AA606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 17:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12AA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtVrFVHQ
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7a6e560f580so698572137.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 09:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836944; x=1797441744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3U9UlXAobO6d/ASW+CvIg1uesJYYej2fWyQiCVLz97g=;
        b=PtVrFVHQVUCIpvpDAr72P7oBfrXVGvvNVjjB3hq6Ie4kiwvV/XTrt1mRdxPSNXnVce
         karLPDYCApQRGdE4r3p7bN3g5IkJ8GXXSq9tH3Pyi3W6XTO4g1r9ZV+x2E/Lsi3m8fCF
         ++rUSNB3ass5RqY8M+DaWzLo0bBslLNL9MTWwb2dV0EjODJAOY1yZM2T7O/SyfIHBbeT
         7KI3TnWS0KRJUVv5cyUuPeqPXX22jnmwBOnVprGDDBbMHugSo4IN5l0t/0IRoPIaK5vf
         5kZhf9oZrBg3t4SPMmel2MEL92Vy9C7/hWuazCj4Jq5YsN48QWuDTDE5XVGVg0Gto3pa
         RyrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836944; x=1797441744;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3U9UlXAobO6d/ASW+CvIg1uesJYYej2fWyQiCVLz97g=;
        b=nyCCazo1lvHQMhfsCdOhblw5FCtqCruMW98dyx5xjtCCVckY2mnVItypkWWbOrL+wS
         fb9IFyVtHLa6IuF9Vxdd6GtNGwYgQJPPaDheQ2FaN0qNrrAFwnn3BhtYp5En/y49pJuF
         5K9kdp1GiJCU42wdQnxjkribedXA7KmxEx13gzEJalSXROR8VBeaQcAEBus2crpLkS4L
         VfA7ur0DmOOoUZwgO+ZA1W4y4uaDDzXKOWjTm7KTgV6YWlJq94b59BiTsguCN/SzGmRy
         OpIxO9i7sW/0xnCsd5x7z6/6zHIEz+0uc7QByz4RhR3P2F8gnsj2LXcGnVIR/83vbBLh
         OxRw==
X-Gm-Message-State: AB4q+uEusmW1wJ65PGjaUUlrdwjsg57sw6GZo1TP/WHFDnzdy9ZPOwH+
	7PJ+W1SV4flheNyEkwiFqVpxFTowdgQ7sM9Vihd7AELdtTAffApohoExZca68udG
X-Gm-Gg: AZFdTZdOcvnRYXaDM1x/e+Ce5q3CbMCCihy8ns4lGsVFABbjNsue4eiPlHyAtrlxuU7
	kqkdVJZOBejViQrBA3MwKfke4KMLryVtoKAKGtCcfdYhMwmPcWIg193LL4tHVdaEOSjbMyhKMvt
	aqbH0DdT+XQoK/ymhQYZbT5z+QtwKW8RtF5yqnPNjGm2i7Z7noA+oCp3CXthb1LbJ0ADp82BzH+
	9VKzN6/N7gx/pSxz324zY3eGznpxAN45EdpuYUokTeIarOmiVPqBIJGZtqBRCVl/xdMiIHA9iqr
	nNJJZ0THZN+jCvdzsIrkxDr2lOOSZFtSiHEEPL27lEi+wTXq1NWZy61raQPVxhMm5WLc6Qo2NlF
	/cml4+2v4HU5v9uqCcq6DdhS6vjUw23FYEucjy8lmvR9tltV5qRaY1b9HvxdkuDh/ld1ekmt2p4
	zX8FMVi8UuyQEQRr+AgyRRLjXTYFGRySc8yjRBVXMEYdxGxYQNsoodMiBz0OOss9br/ITbZwVoh
	gmKLycws7Ye6hi8CbDxlNlwkAXf1b+MW7qGTHy0HjVOTv57Nh0d9NEnYm3XneUA/zFWzyLw7oS3
	w1M6z08ZEG1nKJoefHWoGk21Lk+sfAKArz3yDRkhUnVEQPssXuw5DlmpSq8DaqQJeP9yQulWKpA
	+1MiiCh+Z3zNsNdhoLNkAg0bjd+q6BZI7kJrM39I3HUMVDFC4O9deBgA=
X-Received: by 2002:a05:6102:5124:b0:7bc:dd88:add with SMTP id ada2fe7eead31-7db48fa0dbcmr1478673137.14.1796836943524;
        Wed, 09 Dec 2026 09:22:23 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db481730a1sm1228242137.2.2026.12.09.09.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:22:22 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: davem@davemloft.net,
	kuba@kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [GIT PULL] bluetooth-next 2026-12-09
Date: Wed,  9 Dec 2026 12:22:15 -0500
Message-ID: <20261209172216.3169356-1-luiz.dentz@gmail.com>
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

The following changes since commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da91faf60:

  Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference (2026-11-24 11:54:40 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git tags/for-net-next-2026-12-09

for you to fetch changes up to 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845:

  Bluetooth: L2CAP: Keep credits from completing security upgrades (2026-12-09 12:11:10 -0500)

----------------------------------------------------------------
bluetooth-next pull request for net-next:

core:

 - Add initial support for HDT PHY
 - Add HCI_OP_LE_SET_HDT_DEFAULT_PARAMS support
 - ISO: Add extended QoS with the HDT rates
 - L2CAP: Add MIC length validation for HDT PHY
 - Add initial support for EKS
 - Add EKS Opportunistic Encryption support
 - Add HCI interface for HW rfkill events
 - MGMT: Send Connection Subrate on LE connection and update

drivers:

 - btintel_pcie: Add YoYo debug support
 - btintel_pcie: Add HW rfkill interrupt/doorbell flow
 - btintel_pcie: Add LOG_MASK based debug logging
 - btintel_pcie: Add fatal error injection test mode
 - btintel_pcie: Add support for paging over DRAM
 - btintel: Add UEFI standalone static SAR support
 - btintel: Add UEFI BPMO support for PeP
 - btintel: check FIPS status before firmware download
 - hci_qca: Add M.2 Bluetooth device support using pwrseq
 - hci_qca: Support QCA2066 on M.2 connector via pwrseq
 - hci_bcm: Prefer a valid platform BD address
 - btbcm: Add entries for BCM4364B3 UART Bluetooth
 - btbcm: Add default address for BCM4345C0
 - btmtk: request LE data length for MT7922
 - btusb: Do not set BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips
 - dt-bindings: realtek: Add RTL8852BS

----------------------------------------------------------------
Ajay KV (4):
      Bluetooth: btintel_pcie: Add yoyo configuration for trigger tlv
      Bluetooth: btintel_pcie: Collect dump regions from yoyo region TLVs
      Bluetooth: btintel_pcie: Dispatch yoyo triggers at timepoints
      Bluetooth: btintel_pcie: Rename yoyo enable flag to ENABLE_YOYO

Ajaykv (6):
      Bluetooth: btintel_pcie: Add initial YoYo debug support
      Bluetooth: btintel_pcie: Validate the YoYo DEBUG_INFO TLV
      Bluetooth: btintel_pcie: Configure YoYo DBGC buffer allocations
      Bluetooth: btintel_pcie: Add yoyo support for config set TLV
      Bluetooth: btintel_pcie: Add yoyo configuration for debug region
      Bluetooth: btintel_pcie: Add yoyo configuration for Hci cmd Tlvs

Ali Firas (1):
      Bluetooth: SCO: avoid deadlock in sco_conn_free()

Andrea Mastellone (1):
      Bluetooth: L2CAP: Accept LE Flow Control Credit with identifier 0

Arnaud Bonnet (1):
      Bluetooth: btmtk: remove redundant memory barrier with helper

Bilal Yazıcıoğlu (2):
      Bluetooth: btusb: free skb and setup packet of deferred TX URBs
      Bluetooth: btusb: use dev_kfree_skb_any() for deferred TX URBs

Bin Luo (1):
      Bluetooth: hci_conn: fix use-after-free in le_conn_timeout()

Birk Skyum (1):
      Bluetooth: hci_qca: Reset the in-band sleep state on power off

Catherine L (1):
      Bluetooth: btintel: Add UEFI BPMO support for PeP

Cen Zhang (2):
      Bluetooth: RFCOMM: Reject listen after socket shutdown
      Bluetooth: RFCOMM: Close DLC on TTY registration failure

Chandrashekar Devegowda (1):
      Bluetooth: btintel_pcie: Add support for paging over DRAM

Cheng Jiang (1):
      Bluetooth: hci_qca: Wait for baudrate change event on WCN6750/6855/7850

Chris Lu (1):
      Bluetooth: btusb: Do not set BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips

Daan Bouwman (1):
      Bluetooth: btusb: Add QCA Rome support for Surface Laptop 3 AMD (0cf3:e303)

Dickson Wu (1):
      Bluetooth: hci_event: Requeue failed name resolutions

Enjan Chou (1):
      Bluetooth: hci_conn: Don't leak hci_conn when dequeuing its create command

Eric Dumazet (1):
      Bluetooth: hci_nokia: use skb_put_padto()

Frédéric Mahé (1):
      dt-bindings: net: bluetooth: realtek: Add RTL8852BS

Hex Lindqvist (1):
      Bluetooth: qca: Disable SoC debug logging for WCN3990

Iaroslav Voitovych (1):
      Bluetooth: MGMT: Fix Read Advertising Features hiding instances

Jason Perlow (1):
      Bluetooth: btbcm: Add entries for BCM4364B3 UART Bluetooth

Jeremy Dean Clifton (1):
      Bluetooth: hci_event: Ignore BR/EDR-only events for non-ACL links

Jiayi Zhang (1):
      6lowpan: don't take RTNL in the short_addr debugfs getter

Kevin Dewald (1):
      Bluetooth: MGMT: Send Connection Subrate on LE connection and update

Kiran K (13):
      Bluetooth: btintel: check FIPS status before firmware download
      Bluetooth: btintel_pcie: Add LOG_MASK parsing from debug INI
      Bluetooth: btintel_pcie: Add TX/RX packet dumps under LOG_MASK
      Bluetooth: btintel_pcie: Add alive interrupt logging under LOG_MASK
      Bluetooth: btintel_pcie: Add Sx transition logging under LOG_MASK
      Bluetooth: btintel_pcie: Add MAC access logging under LOG_MASK
      Bluetooth: btintel_pcie: Add target memory read logging under LOG_MASK
      Bluetooth: btintel_pcie: Gate mailbox logging behind LOG_MASK
      Bluetooth: btintel_pcie: Reject user coredump until firmware is operational
      Revert "Bluetooth: btintel_pcie: sync mbox tlv parsing with GP0 alive interrupt"
      Bluetooth: btintel_pcie: Serialize doorbell writes and target reads
      Bluetooth: btintel_pcie: Serialize MAC access requests
      Bluetooth: btintel_pcie: Fix RX hdev publication race

Kyle Pepper (3):
      Bluetooth: request LE data length for MT7922
      Bluetooth: L2CAP: Restrict LE credits to connected CoCs
      Bluetooth: L2CAP: Keep credits from completing security upgrades

Lee Jones (8):
      Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
      Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
      Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()
      Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
      Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
      Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
      Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()
      Bluetooth: hci_qca: Cancel memdump work items in qca_close()

Linus Walleij (2):
      dt-bindings: bluetooth: brcm: Allow a platform BD address
      Bluetooth: hci_bcm: Prefer a valid platform BD address

Loic Poulain (5):
      Bluetooth: hci_qca: Set 'bt_en_available' from pwrseq controllability
      Bluetooth: hci_qca: Embed bt_power in struct qca_serdev
      Bluetooth: hci_qca: Support QCA2066 on M.2 connector via pwrseq
      Bluetooth: hci_qca: Flatten struct qca_power into struct qca_serdev
      dt-bindings: connector: pcie-m2-e: Add vendor LGA connector compatible

Luiz Augusto von Dentz (13):
      Bluetooth: hci_event: Disconnect if the encryption key size is not valid
      Bluetooth: L2CAP: Fix deferred LE channels being disconnected once accepted
      Bluetooth: L2CAP: Fix rejecting all Enhanced Credit channels if one is refused
      Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted
      Bluetooth: L2CAP: Don't offer deferred channels before security is met
      Bluetooth: btintel_pcie: Allow COMPILE_TEST without ACPI
      Bluetooth: Add initial support for HDT PHY
      Bluetooth: ISO: Add extended QoS with the HDT rates
      Bluetooth: Add initial support for EKS
      Bluetooth: L2CAP: Add MIC length validation for HDT PHY
      Bluetooth: Add HCI_OP_LE_SET_HDT_DEFAULT_PARAMS support
      Bluetooth: Add EKS Opportunistic Encryption support
      Bluetooth: hci_event: Fix not emitting Device Connected event

Manivannan Sadhasivam (2):
      Bluetooth: hci_qca: Add M.2 Bluetooth device support using pwrseq
      Bluetooth: hci_qca: Rename 'power_ctrl_enabled' to 'bt_en_available'

Maoyi Xie (1):
      Bluetooth: btmrvl_sdio: Bound fw dump count by memory table size

Michael McAllister (1):
      Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Mingshu Liu (1):
      Bluetooth: virtio_bt: fix skb double-free when send fails

Mohammed Alquraini (1):
      Bluetooth: L2CAP: Fix accepting channels with insufficient security

Ravindra (1):
      Bluetooth: btintel: Gate UEFI configuration on GUID lock status

Sai Teja Aluvala (6):
      Bluetooth: Add HCI interface for HW rfkill events
      Bluetooth: btintel_pcie: add HW rfkill interrupt/doorbell flow
      Bluetooth: btintel_pcie: Move debug INI parsing to debug file
      Bluetooth: btintel_pcie: Add fatal error injection test mode
      Bluetooth: btintel_pcie: DBGC flush doorbell and dump rate-limit
      Bluetooth: btintel: Add UEFI standalone static SAR support

Sasha Levin (1):
      Bluetooth: btintel_pcie: Fix context analysis errors on req_lock

Simon Mikuda (4):
      Bluetooth: L2CAP: Don't lower the MPS of a credit based channel
      Bluetooth: btbcm: Add default address for BCM4345C0
      Bluetooth: hci_sync: Fix closing all BISes while their BIG is created
      Bluetooth: L2CAP: Fix missing key size check for L2CAP_ECRED_CONN_REQ

Thomas Gerner (1):
      Bluetooth: btbcm: disable read tx power for BeagleV-Ahead

Ton Sharp (1):
      Bluetooth: hci_event: strip Broadcom vendor bits from legacy adv report type

Tuo Li (1):
      Bluetooth: hci_bcm: fix NULL pointer dereference in bcm_set_baudrate()

Uwe Kleine-König (The Capable Hub) (1):
      Bluetooth: hci_bcm4377: Use named initializers for pci_device_id array

Weihong Guan (1):
      Bluetooth: hci_event: Use the fallback address when no Local RPA

Xu Rao (1):
      Bluetooth: hci_vhci: Report write readiness with queued input

Yuho Choi (1):
      Bluetooth: btintel_pcie: Clear bus master before freeing DMA buffers

Zhao Li (4):
      Bluetooth: L2CAP: Fix remote removal of fixed channels
      Bluetooth: L2CAP: preserve queued frame FCS format
      Bluetooth: L2CAP: keep ERTM state when cloning a frame fails
      Bluetooth: L2CAP: keep ERTM state when resending a frame fails

luob87709@gmail.com (2):
      Bluetooth: 6lowpan: publish netdev after registration in setup_netdev()
      Bluetooth: 6lowpan: unlink closing device and protect RCU lookups

 .../bindings/connector/pcie-m2-e-connector.yaml    |    8 +-
 .../bindings/net/bluetooth/brcm,bluetooth.yaml     |    2 +
 .../bindings/net/bluetooth/realtek,bluetooth.yaml  |   11 +-
 drivers/bluetooth/Kconfig                          |    2 +-
 drivers/bluetooth/Makefile                         |    2 +-
 drivers/bluetooth/btbcm.c                          |   16 +
 drivers/bluetooth/btintel.c                        |  497 ++++-
 drivers/bluetooth/btintel.h                        |   19 +
 drivers/bluetooth/btintel_pcie.c                   | 2120 +++++++++++++++++---
 drivers/bluetooth/btintel_pcie.h                   |  201 +-
 drivers/bluetooth/btintel_pcie_debug.c             | 1144 +++++++++++
 drivers/bluetooth/btintel_pcie_debug.h             |  522 +++++
 drivers/bluetooth/btmrvl_sdio.c                    |    4 +
 drivers/bluetooth/btmtk.c                          |   12 +-
 drivers/bluetooth/btmtksdio.c                      |    8 +-
 drivers/bluetooth/btmtkuart.c                      |   11 +-
 drivers/bluetooth/btqca.c                          |    1 +
 drivers/bluetooth/btusb_main.c                     |   31 +-
 drivers/bluetooth/hci_bcm.c                        |   32 +-
 drivers/bluetooth/hci_bcm4377.c                    |   11 +-
 drivers/bluetooth/hci_nokia.c                      |    9 +-
 drivers/bluetooth/hci_qca.c                        |  220 +-
 drivers/bluetooth/hci_serdev.c                     |   18 +-
 drivers/bluetooth/hci_vhci.c                       |    5 +-
 drivers/bluetooth/virtio_bt.c                      |    2 +-
 include/net/bluetooth/bluetooth.h                  |  102 +
 include/net/bluetooth/hci.h                        |  224 ++-
 include/net/bluetooth/hci_core.h                   |  112 +-
 include/net/bluetooth/hci_sync.h                   |   13 +-
 include/net/bluetooth/l2cap.h                      |   33 +-
 include/net/bluetooth/mgmt.h                       |    1 +
 net/6lowpan/debugfs.c                              |    4 +-
 net/bluetooth/6lowpan.c                            |  192 +-
 net/bluetooth/af_bluetooth.c                       |    6 +-
 net/bluetooth/hci_conn.c                           |  305 +--
 net/bluetooth/hci_core.c                           |  114 +-
 net/bluetooth/hci_event.c                          |  956 +++++++--
 net/bluetooth/hci_sync.c                           |  826 +++++++-
 net/bluetooth/iso.c                                |  264 ++-
 net/bluetooth/l2cap_core.c                         |  548 ++++-
 net/bluetooth/l2cap_sock.c                         |  154 +-
 net/bluetooth/mgmt.c                               |   15 +-
 net/bluetooth/mgmt_config.c                        |  109 +-
 net/bluetooth/rfcomm/core.c                        |    1 +
 net/bluetooth/rfcomm/sock.c                        |   15 +-
 net/bluetooth/rfcomm/tty.c                         |   11 +-
 net/bluetooth/sco.c                                |   76 +-
 net/bluetooth/smp.c                                |   96 +-
 net/bluetooth/smp.h                                |    2 +
 49 files changed, 8075 insertions(+), 1012 deletions(-)
 create mode 100644 drivers/bluetooth/btintel_pcie_debug.c
 create mode 100644 drivers/bluetooth/btintel_pcie_debug.h
