Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263294;
	b=NJ6+Oa5zKKP7iA3NQe43vngU7ivaXNhCPAbfN96YgWKnxzf46zQOy1pHnIA1fZ7yNMeO
	 LMAPq/Z6ltEHCH6cxVpFuwanW3O0koHwJN9UtIHZKoP11CB2RvyAh8+/x3gZubSkJu2h5
	 +bFSiqF8GzsVLaNpZyUIqZnmjNrmaxm9uFBGasQruGC7/7rI0Zq1TqzSL1H44n149eXxs
	 D88rHZ/hgndFsE5LV+/6+ANm+gGNiubn4wSGMR/01xzv0pkc75SdqKPjLIOH9QU414oA/
	 QQVre59ctflWQcElpLdeVqT1vSIIluahRlx6tsDEHpkZ1FIQNt39pXBXCzoc4hMy71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=x6eKSAAefZC/VTZfmMh78fxZY/HxMZuFR5qT0DzbmT0=;
	b=0cTji570KwTWuoG6LrOCjHz6o6uC9kLwLjW4YtYnrs4Ue9xeQDTW0wmxeBbqQUQ1qz3X
	 ewmr2XuIDJSavRN7GemGp6Wo+AF4QrlFRmpFKvgE/DWql4xco7MhAPgQ2xnSIfxmQLIfs
	 IjXyO2hsGk919ab7TRRepJrz54J4tnhkur9lvtnNNN31VtxcW6kmM77O3n+Ky3uEYSzLe
	 1Al6x4NKtYcKVKUCaWDU1F1bc8QmMw1PaJlloGj4EnA2Ffu0C5tGuJmQIs2N338RmK2dD
	 81LJurGSwbmSqLsllwZkYr4j9wqB4Y5FIssqKSXGZZaxW7viPmZ94jJLq/5Z6ZTPsKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcMFBxXr;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B0C606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcMFBxXr
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-980c4258105so2037088241.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263293; x=1797868093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6eKSAAefZC/VTZfmMh78fxZY/HxMZuFR5qT0DzbmT0=;
        b=zcMFBxXrs3yn+7OSXrbnlQIsEwDRNsoCcj8W6nT/EJq4+hgJBWkx/0dzHd24K2t1FG
         k7ro6Bo8DiLpDEbx4wfgt8Ikv3Mah0SwQE0+baiFEWTelAvSN/2hml3n62jFQwsKvAzk
         n9WlaHlSvtStfUidjJ9hhKs3nX9I2fUyZbCDtwrDPxrOsb0t2mJshK8a9rQbsA4Bg2no
         7J+zlzfuSYjkUE0dYO11/Qqgjq0eyvhnsbN/whcQzdXg7U1YvPGMCNbrViHLbAVHvrC2
         HdaCoMM399IT631bopnUgIARd4pC+BAIxVOWnkhi1jyxzitSwImBk9brg+mE6mXkPSgo
         6Z6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263293; x=1797868093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x6eKSAAefZC/VTZfmMh78fxZY/HxMZuFR5qT0DzbmT0=;
        b=EptJSEFiBrLa8QJz+xmXANDX/ZZBb1PK5k9YlgnOCTXjlMqa/UBWdiKPMwEnG7WvXl
         h/AvGeaUdnrZn4v8NOTB5Qlo4EhN2RxzzcbKiAh4nvr82a3xOHC+0xjzXLdY1Yj7nLQ9
         QzIMYUNJH9+NBACcYoOW0zm7zNhF1uYD+Ibi8fv6PcaZNCsigLS0ZLQHcxD2hTVCKovM
         Bea8ZZ9Pm8gDMrTSzCvICctqbDti1bVnjDkOzJfhmZCa287LoJhJcnxl5qkYd0gNCDb+
         XHP3gJQoZltxVOzqu9gE/uOexSmOP6s22TQsc2X4IiwBB0JSaLQBVqXTTN8RcgRyQRRX
         SD+A==
X-Gm-Message-State: AB4q+uHQKrWtHxZyn+3XW2IMdy6lT2d1J2SvMgkyb2erXEQOmYR6Ass2
	sxeqiC1+VpRvss28FlFFk/2b4qDnOan23BeOnNcBpVtuuworEomQRF51GK8kUoGT
X-Gm-Gg: AZFdTZdt32L8NVc8Fs4DRYn4hp3MpM7SyLbawKNFluHEUwqwKErNHiFwSBc1JW7TYIK
	va9VqWeHBDtZnH9GSQkm2gL+nMJ4kZoxxRRVFIcgak/jQOy7j133QMkWPAl52u8gEsbP+g9LyU0
	/+nHPpEcx7fet4PxM7jwzCmzQp2lqfyF3GV2cL429em9cvzhaHNxqiy0g2Q1fPNshL8yn/8NfBm
	nDoq1k8fTz7gMC4ZRxbwfG2z8Y56tXxlTM2FryQ+xuWukbX3b8yhFy5SW8W/OQjOBhIV4HB/0tJ
	Bvz8Nv7x79S4JajpFaJrS7QZvw3OkI1HsDUp6JGcRR4v5tqrPJrgsWZwtwkb/8J4b+TlhIINtar
	LsEeEbtBtIXWwckURtwwYCprgv2zm4n/AoZjyvQHq1vbsiwCRxmBsuFrIJdvym+jNzxEy6r94ih
	ldqwW2q3gBVg/EqilwFYi7QZnhCazKQ0onwCWOKS/IVGUkzO3nHaH4wswHlIcH9UV9HvagTILxN
	E3LFxn4lquYT+WBsLDuqkMzvEgkdzSx8pyZKJvp2wSdtWZJILn08P78ZH2CBHx6fcu3s6gSJVOK
	DOFXIpOpawbumkq5PQCPp4Rtmnp8xe+1bez2Jyup/iiiLEsQj8OykymLkNBQDLbGH33blBgV+PC
	iOFJGFdfNY/uJvY/+FFa8NQz9CezFYP3tit8bzs5Rosei5EnaiClEwn8=
X-Received: by 2002:a05:6102:6897:b0:7db:28b6:e5be with SMTP id ada2fe7eead31-7db88cc8911mr4234978137.14.1797263292694;
        Mon, 14 Dec 2026 07:48:12 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91b47281sm1404575137.11.2026.12.14.07.48.11
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:48:12 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v11 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Mon, 14 Dec 2026 10:48:01 -0500
Message-ID: <20261214154804.910407-1-luiz.dentz@gmail.com>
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

This fixes the discoverable timeout leaving Inquiry Scan enabled, and a
broadcast sink reporting the QoS its socket was set up with rather than
the one of the broadcast, e.g. a 40 octets SDU and a receive MTU of 0
for a 48_4_2 broadcast sending 120 octets SDUs.

They were found, and are covered, by the BlueZ functional tests
test_gap_discoverable_timeout and
test_bap_broadcast_ac13_transport_acquire.

The series is based on bluetooth-next commit 683a8aa7362c ("Bluetooth:
L2CAP: Keep credits from completing security upgrades"); it uses
struct bt_iso_qos_ext, added by 55d94a757e06 ("Bluetooth: ISO: Add
extended QoS with the HDT rates"), so it does not build on mainline.

Changes since v10:
 - Patch 3: a BIS synchronized without a BIGInfo takes the one its PA
   sync socket received since the BIG sync was requested, if any,
   otherwise its receive QoS is cleared but for the maximum SDU and
   latency, instead of keeping the defaults. An unknown PHY in the
   BIGInfo is cleared, as le_phy_qos() does.

Changes since v9:
 - Patch 3: a BIS no longer inherits the BIGInfo flag of its PA sync
   socket, so it reports the QoS of its connection. The RTN, which only
   applies to a Broadcast Source, and the latency, which is only known
   once synchronized to the BIG, are cleared on the PA sync socket.

Changes since v8:
 - Patch 3: stop setting the encryption of the PA sync connection from
   the BIGInfo report without the socket lock, as the PA sync socket
   now reports it from its own QoS.

Changes since v7:
 - Patch 3: report the QoS of the PA sync socket from the socket, which
   the BIGInfo updates under its lock, and stop writing the BIGInfo
   into the QoS of the PA sync connection, removing the race between
   the BIGInfo report and accept(). Map the LE HDT PHY of the BIGInfo.

Changes since v6:
 - Patch 3: clear the HDT receive rates, which the BIGInfo doesn't
   report, and update the QoS of the PA sync from a BIGInfo received
   during the BIG sync once all of its BIS are accepted.

Changes since v5:
 - Patch 3: always take the maximum SDU from the BIGInfo, so one of 0
   falls back to the Max_PDU, and keep the receive QoS and framing of
   the BIGInfo when userspace sets the QoS of the socket.

Changes since v4:
 - Patch 3: track whether a BIGInfo was received on the socket, with a
   new BT_SK_BIG_INFO flag inherited by the PA sync socket, and set
   HCI_CONN_BIG_INFO from it whenever the BIG sync is requested, so it
   is right for deferred setup and repeated BIG syncs. A BIGInfo with a
   maximum SDU of 0 no longer overwrites the SDU, and the Max_PDU is
   used if the SDU is still 0.

Changes since v3:
 - Patch 3: use the Max_PDU as maximum SDU whenever no BIGInfo was
   applied before the BIG sync was requested, tracked with a new
   HCI_CONN_BIG_INFO flag, rather than only when the SDU is 0, which
   it never is as sockets default to 40.

Changes since v2:
 - Patch 2: point Fixes to 0a766a0affb5, which made the QoS of the
   listener be copied over BIS connections.
 - Patch 3: fall back to the Max_PDU as maximum SDU if there was no
   BIGInfo, and stop updating the QoS of the PA sync once the BIG sync
   is requested, as it is then in use by it.

Changes since v1:
 - Drop unrelated devicetree changes included by mistake in patch 1.
 - Add patches 2 and 3, fixing the QoS reported by a broadcast sink.

Luiz Augusto von Dentz (3):
  Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
  Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
  Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 31 +++++++----
 net/bluetooth/iso.c              | 92 +++++++++++++++++++++++++++++++-
 net/bluetooth/mgmt.c             |  7 ++-
 4 files changed, 118 insertions(+), 13 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

