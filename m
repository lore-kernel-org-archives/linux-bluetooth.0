Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015864;
	b=3Rnm4FB7j9zBiD0j2O0FRs48hqXZWYlTCou+D7uey1bdV4teVz/RI5V3ktmSJOfRUoiI
	 eFDfZtaqzEwdzxjtbmfxuHF8G8+ueO8RSitlT0DR0bsGOfuu/GI8kE+00DT+LUCWUtRmT
	 tRrh3GWvbTNzWr97kwmFjnNX8rSZwA8nWzqahoWryREpieHw0KirBW+XsNcuVY4HVuGVf
	 UF1dEUZaONOGoFofxhryxDxRCmELFIiRBORphyKILXXYaPOC1S7TZzkDFqhpeBcqZBh9K
	 tHizhvILIm3Rzau35e/6pUZQbF/hXEpVHBfTt2z48sUQr/MLVs8HEeSto/Tn4/j6m/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9QuT26vF4kGJA//pSV77PsDt8B6leq2UhjxWgEpbE6Q=;
	b=E+oVX/SDuRY5irQFgWWxQjUUTuEI5IJtUecC2qrDHAi5fBT4T+UhHZ8bKBFuG4Bkuqul
	 5cRcqE+oPhegvp22KggTc+N9xWoZprh88riRZMfWVc65QLxMEHZGeV/W2VJvOiyeUPN1C
	 /YaVS/s3zNmDXPgYAi04NvVI+X0uOVV+e0YF3+Bx33LUdvkFQGb6gU1d1ANJMjv0gRClV
	 +s1Xau/UiV4cl5MemGJ/zU9ah0VSzzSoGo03yl05VAKHbuB7EB2YRrHx0tgEavfLo02Kn
	 nLa893vPj7Hde/+BeKOWBirbBYtrrVAxI13oSrJHVp8MDqE9yWsND7qkv1aTRH6ydBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upbVISBP;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16747606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 19:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16747606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upbVISBP
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso325332241.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 11:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015863; x=1797620663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9QuT26vF4kGJA//pSV77PsDt8B6leq2UhjxWgEpbE6Q=;
        b=upbVISBP8Gkb6db3+02bHG0rVxbMyrQFVSn4rpcC2oJqiUGeF13x676EC1f8xyq6Pv
         sDvzaB70xCRhAN7aFN5mmd15RnJ8qZfBeorSV5oFA/qsg4Hna11qKINitNfRQ5CJ5GLP
         pcUzH9M1pD2X1GnyLyYgmRf0zF5qoWk60jIbUK+QUuCCmR7fJqUtG356ieXexw5qKo/f
         YFO8nyOuciM0dWB9pIFtxPzXsezcmH/MblQhcdYPceb1txPiuhsVUKkO9L7f2hg45H+n
         mOPz0OWlF0p3KVMVxETV/xuF81oDaxcTqB0v5Or5fz0+j8ijd+pHwnGWVrIaXEbLLvsE
         OXaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015863; x=1797620663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9QuT26vF4kGJA//pSV77PsDt8B6leq2UhjxWgEpbE6Q=;
        b=DV0NxyQSC0G3ZGSad0IPnjUmZ8SrB+0dfU1/MpANHDWDDpKgym18Ngj8Dx2bdAl+11
         0M7od3EkFPmbogcEsAqXCc+cxJaEv4nWqi6MsWoncGv9odr1PC6Ofm1K54xCm6gDtz4W
         nuRx7igYfRIZvGh8unX7wAHWLrPAdbyvQlH1hAYjdCLjmeSrgRD8RBpFbD+AMmegr9sA
         yTDEFeNYKRcspEHBoj5Gv+ocXYqp0kUXrcYrcPXNHXq0PRFtHlx8ZdxQ80ohRjYJd5JP
         FnUw4JPVsQkhJauqFJh7vJlDKI/iyInmFAbeXf60VY6lKpk8HhuQIuIM6ckFhd9VITEg
         lJVw==
X-Gm-Message-State: AB4q+uH7KtL83UqCT4UUutI9Ivhc0IuNcQPQRqwjSj0YziO5jxG6bIUI
	4SL8pZnbYx/A1EHX5PSCn2L1Ww4sS9OXm8+iPOiKwmkKLSKDzfPTCUkDEn55oIG+
X-Gm-Gg: AZFdTZdgM6z30ek66wXp+yfTN/xbJPjjmSvi9Sec2TbdXvtZBeSYgIfT56JuoePwABZ
	YaVeC9xCikqjyXuMxDm41iaI+b1mPsYzvIVXmZM+8H0INqzrutUvP4njHiGavnW2gSCvMzT4Xmw
	JrrIRVdyzMPrIl8yBMg7eO0j7b1QqwkYB+kGaOFiobTC3GLnkuFjfUb9y0H0kItNAZgl7p5mC4+
	k8CnCwUOslzyNqya6GLuE0N32V26qJlnhb3Zg7Bh9crY8TSOuGv/iEsA2uvJTOGnf3WE0KBonmC
	D0aOfhnpbC+6eD7+mfzqlislJ+bQb1NuQKrzGKe0+DCqeTyq+nGyWJ/2GAnykO/CMa423osZTYG
	HAjvrWtnyInpt1Ee5BAP5VdtuZhPqNkQn0J8bk+KLk1REMp/w6s9AvjEUaR979BeOoyGp7AdHY7
	S6tWobLp+1tH4H03EpP/HgBLlOboNqSTjn/t9bmP5EXEApyAo+cIvfJDrqipnNuU62h+RDY2VTR
	Ttsevr2aqxT/35HdlFEmIe9geisV0aIdYz3/bdmOs7vcARrOos5nZzypAba9xejHIUdv962DsKE
	xIhZoPf5QVABdZ48Mm3vvSAFQpz6PNsf5iFoNgVfs8FX+uMe16BTtnyVM+jnq+jYQQR7o8Vfqxt
	lTxPhWDKTyX3U0MvLiIwDhSeZXpYqxNH6Z8AcPodDglihWMsdicFkDBCDNNmyzBKquYDkSWRNud
	LRbA==
X-Received: by 2002:a05:6102:2912:b0:7da:dbbb:2e3a with SMTP id ada2fe7eead31-7db731971bfmr2469253137.17.1797015862794;
        Fri, 11 Dec 2026 11:04:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b798sm1405535137.3.2026.12.11.11.04.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:04:22 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v9 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Fri, 11 Dec 2026 14:04:10 -0500
Message-ID: <20261211190413.7250-1-luiz.dentz@gmail.com>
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
 net/bluetooth/hci_event.c        | 25 +++++++----
 net/bluetooth/iso.c              | 76 +++++++++++++++++++++++++++++++-
 net/bluetooth/mgmt.c             |  7 ++-
 4 files changed, 96 insertions(+), 13 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

