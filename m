Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417543;
	b=gNEwdHuK7tQBJnyLlnEbzRDAstjLogO+r1FHoL39nZW4CdduYjyveA5QJjjQhpKfikLS
	 tQVoOLLlODBV0O9MQK2PNrKjFkWwIQfw2iSAId/Phy7wVgcXrLj2HZWSfZRhQjo/hjQDD
	 kdvW2POfST9goqaXTm/cAwC3HBRy+VemD9T9+DpmBUnXem23dY/tSdVkU72qTnyDUpF2k
	 OJgGw29MbJBSAvl2ptc0n5nO+6sbN6JgCOO8/yC8l0BCL4j0B3fgNGdLZblFPg+VK/r7e
	 uW+ATcAdqJjMAorMtphm/FxvA0dRTT8aVHF7TTcAL71O3626rWNsvvtJx3AuewA31Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=s4SbDGPhFIHQfU33UgP58/ZybUyKkGZ94SDibKxRINY=;
	b=e4xRzFCNVwNuNsuRguqFNguCbr2UsfMh4kLIXTfn4n6itRfTBDfF5kFpLFfpS5gH/z8J
	 ATqYDmokruHwD/Sed3WBEJuyfqRD/ff50tg2oB7G2TtaMJ80YMl8x8JMPOLcktegzf9Sv
	 iokR3wER0tq5/yDU5aPSHMkpg20atacMvMYa1yl1GgdJZ7vzrd7DGo33ORN5+2SXurzT9
	 Ra/Ng9e0Z4Dp/VbfApB96UQ5AvUKk+QafRx9bomLdxunRwvothC6Vm+HBQpgxEkapVMVr
	 y84Lk1qOkGUr01Cltw470FHax39Uyk7ujOh2qqvFR/2M4lEUeoGlpmLUpJkEsCBj8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQTbNYuN;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B122606A683
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 10:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B122606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQTbNYuN
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1732018c88.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 02:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417542; x=1798022342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4SbDGPhFIHQfU33UgP58/ZybUyKkGZ94SDibKxRINY=;
        b=MQTbNYuNg6R477xFG8BXgoRGjQo7fxpeoFQN9JYqQcIA89o8vam4nhKnJ6BMaTuImZ
         lIZWX0Xo5IvkZ8tW6Z2KFifnckcC/k4F7pd+hh4xJ36KSedjUZRWY7WZOrX6D9l15EO3
         rqO4cY8oKd6bqUoCJrx09CGciQiQR5SzsMKOqyWs6//5juw3TRoea+fsEiwKhFNC0vJ3
         smd8qzYGuhLTQqc+222j8bbST4xdiRpMHAZM4irQQoyDHgouzoCJaF+DzR0W+iWyMc5q
         h9+3n3DVmXpz7F1Lv7kzxiXPQMttIZdZlu6OCViwo5nNc3Qi1kQ1MgUvnkAHccI7m2tE
         35cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417542; x=1798022342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4SbDGPhFIHQfU33UgP58/ZybUyKkGZ94SDibKxRINY=;
        b=e228Wb9X69AYPUuEwGCPrpZnAmC7pB+K0MECqPh+gX5xLCIBE78wVHzJV8TCEthCcz
         DfoouSEIpKuPhYaOFDlyOIEcGTkZKCLFwEBiUaPK97YwHJPdKO8oxrNvCKp3R3PJvVTw
         LUYIJI0tKFi8DmBjBw43XQ8REuPmM4KmaXp7CbTiMyAH/rVkZjGKHXP7qs1opuZOdF5n
         sm+23fdZ2pNCoLkgcReMyK6KE7pkO6xOfmU3KBFzrXB8sKzDY+wjn02kPxttKS+VzJtD
         sWg4h6PzVlvAPvVvVSfVwo4GtuCBFSuBomuTK+XZu2y34ysWNBbzOKO0ABiFQNxwH79K
         aMZw==
X-Gm-Message-State: AB4q+uF5IqtdsuqoDfvQajRbT5uHS2qzRSRjQoCbsiRUigRG+UkwNTaJ
	9dPqHKgMKGq0ntZTHzCdm/LzGjs5QxipadRprSw6w+hCuySSsbgMugqJ7VICg9zH
X-Gm-Gg: AZFdTZcekE8EdMasWGpr7FOF2m2rpLHNwx5uaPMoDrBvKVs5sQ3WLDkKpJGy2NV+blf
	oUy5FPAEmOUIHxnK/9s2nPBylTjFf5XCZj4Xa6vP+SPMkwyHEX9NrHM4DIM2Dbb8Wfk598mDk85
	Q3sZ50UXccyfm7leRaHKOMmF2L+KcoPr7f2pJEy7+lRpiMlS3aNaBIcz3NX2ZvbAZ6i6wgJ4hP0
	DRNwm3uMpoLNbANVnVYzBmdDmGYX/hXBwEPswJZHnRtn0VGYwvuVtZWF/zsaC7kVsZr3DO+aKUp
	BuSWjlMjTz0Sv/HmoibtXz1eSBQ5Y5dLl84V3KgVu1OccRzPGV3wXrZFLmTJet3Hf3MsDU4cELn
	xwBptFfkDyunQYMt1imJYkg1xlrkXtRH6+MiznZhkLYGJKwgwwnXnasFsohOcZMn/1T+nkLIF6w
	wpz/Ay8lhJm5oVduVc7tTNKUI3r01yNl+wP/+rLpXUN9C7/Bah+E0t/ZM41hw4djqGJMyduL+WC
	w49aUQ1mETRWpfWUPp3FL1U+uT0saNH2ypkjXflAxV1BS0PWNz+tKGbYha7LsiPwBe7mzKIfGP5
	zv0GPU8+rU0nF9v1k9lOLih0rlKIe2TvU/CWP7Ap0iMIuYS8PLUuU+00bLlOdPnA6HdLZycADqw
	JbqpmIdBQFer51Cf8tHQXFlDf7dcflA==
X-Received: by 2002:a05:701a:ccc7:20b0:1b5:e104:d0e0 with SMTP id a92af1059eb24-1b8ee7af083mr1524547c88.28.1797417541502;
        Wed, 16 Dec 2026 02:39:01 -0800 (PST)
Received: from Notebook35 (167-250-30-148.b3dns.com.br. [167.250.30.148])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm9645961c88.12.2026.12.16.02.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:39:00 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Diego Francio <dfrancio@gmail.com>
Subject: [PATCH v2 0/2] Bluetooth: Disable LL Privacy on Intel JfP (8087:0aaa)
Date: Wed, 16 Dec 2026 07:38:55 -0300
Message-ID: <20261216103857.52989-1-dfrancio@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since LL Privacy became always-on in v6.14, the Intel 9460/9462/9560
(JfP, USB 8087:0aaa) firmware crashes with "Hardware error 0x0c" every
few minutes when BLE HID devices are paired, dropping every connection.

Patch 1 adds HCI_QUIRK_BROKEN_LL_PRIVACY, which makes ll_privacy_capable()
return false. Patch 2 sets it for 8087:0aaa. Other controllers are not
affected.

Changes since v1:
- Rebased on current bluetooth-next. BTUSB_BROKEN_LL_PRIVACY moves from
  BIT(29) to BIT(31), since BIT(29) is now BTUSB_BROKEN_HCI_TU_SIZE.
- Reworded the hci.h comment to cover controllers whose firmware crashes,
  or does not resolve addresses, once the resolving list is programmed,
  as suggested by Vincent Larkin.
- Added Cc: stable to patch 1.

Tested on 7.0.x with the quirk set for 8087:0aaa: no Hardware Error for
more than 3 hours with keyboard and mouse connected.
Diego Francio (2):
  Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
  Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)

 drivers/bluetooth/btusb_main.c   | 7 ++++++-
 include/net/bluetooth/hci.h      | 8 ++++++++
 include/net/bluetooth/hci_core.h | 3 ++-
 3 files changed, 16 insertions(+), 2 deletions(-)

-- 
2.53.0

