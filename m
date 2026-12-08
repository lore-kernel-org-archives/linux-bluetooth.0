Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736506;
	b=dgTUtHoU3jbAHJb2BoVdl03+wq5iLCq8KfzkZSczUikOHMZtUuCA4t7SLU3nhMxUi7mR
	 1aEIVZAh6uVqtybViwyfLaiKLpz3YzNhiBxvejbchbggBldi9H1iSGnLlOHJPTsvRPdzp
	 CYwNH/Rfc4dZ/ZbNai4OeM/jEawgfbWNGNZm3AJzOSEf8zKgnxNB1sOrvOz14AB8kQ43K
	 daDDrF+HwBfaEGMQvnk3qy/o3KGfsTyxdMOMXGGdSWsc87zzwuSdZ5gOk7mMe6jNY66Tl
	 /5FKUl7pDTUJRC4y0uGtcDIEyNEGNhwhkbA8E+wY4FOgEYA8n4YgViqtcJFkpV1Oi/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=twDSwqqz1Upk8Fx3ypXjUvU7l5vp3PaCdGtXKg3iR7Y=;
	b=sLCNqsFSyt8aamhlPfiCLkXSuOQEK+8IhSHwWlVaD8ui3kdmg1AAVcfpAgmtzCOYWP/C
	 xijfERtN6BGCdg7dxEiSTFaa4eXHFfcM56nMmzocxyhn0Vkl4FVu8iERxgwN5/Fzv2xj6
	 V5RDEl3Qv4xPd8eyiYOK5ABKTJoZlWk7ASCZOuSufvwlUT9IzARadM42/WqrX9nDo317L
	 UyfUYVFWAPBU3M9YOYFoKeNjTSEE6HrxnGD/NBBvaDQ1TJWuhR7oYxXHiq2LA6Z2NXCD4
	 GvhKVz2osRL9Dktom8gU8cUnyNFDYnSPhXOW6IJkw1VaDBzBBZtp0yJqABHbeOioB5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=VmLR5MQV;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B37606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=VmLR5MQV
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b467581b98so34816735e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736503; x=1797341303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=twDSwqqz1Upk8Fx3ypXjUvU7l5vp3PaCdGtXKg3iR7Y=;
        b=VmLR5MQVJICIHUJPyOATICKf6iGL2FOgX5b58pfX/AB4sO2/vDGMf96sGT8ntWMAUy
         LDIgQAmLQmlD2qgKAvcplVKT0PaEwyiMm0hetTSD8/KJMR7Z3UUp+3GUN5rTrIfe0H29
         RT/RsPOhya4AOGcK7GTy3kvNKEjT766BFTh3s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736503; x=1797341303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=twDSwqqz1Upk8Fx3ypXjUvU7l5vp3PaCdGtXKg3iR7Y=;
        b=NGwOpg6jad3pADB60uQwBkVC0z/yn/s4T7aPGaw62havzUmqg4Ana8y0wVwXYqsrzi
         ulqDu1Gf6ooklheoyZQqJ63kVjDjVjct5/bFDVd3F6jPOsgNamkNSqAZOeYtmrza2L/y
         rbgeu8H3acUkrxYXfhM9dQXJ2A9UXjQhAWLmNP+D0cLVvQlLp7892NfOcH1/vI6wds0M
         TsaVxiMILKY0sdRQiTGIY7+SdjbsLhJv4Vqiq/61DpnRi113TyRBAzjVME6plD5ehr/T
         YY7IdwPAz+N2qKlrj9lVbSuVdi2zjv7aG8rZDqrDbefrh5cNYqpLeT/qQNQsQVXnjQP4
         pP1w==
X-Gm-Message-State: APuU4Z8/aunnRTv6arsn4u8MOk/yH+NzXpdMWKMFzklBkdE9mCjUhI8V
	ZKoONTBZWF6zwcEys/uG2JUYx+wH5mZmpoQHJRzG/vNnC0Uhd04KGyUT/PqEtdiaG/Fn6HETOBJ
	VrhNi6uQ=
X-Gm-Gg: AZFdTZcxCDkuJFZscN7xjQnxVAAWuAlpGjNRPdVzTDsjU/RbeX17Bmp9t4dJJfcRFuV
	y9OAZcIdp89fVvedzWIgXZUa0NiuSqLLdW7SfF3wT8Pz4m99COK3ACAloLPdJJARFSntPl/5asS
	XLiOcO2BmE69glev5O+fSGYXpGPoW5xBmeOMOsIvyONkjzqaFHOCmx9jij+MkPs/oanOuCM6SqW
	HGmOeubN0erq7V7NME65qwqBFIIoGGSONLeapVosTUG1NWETe+5YGxEb5U6VIi7QbKujm8LvVKb
	4dmW7TFNOZqf69xwTOCJEhv8qKIOPGj57Aa+7CYDb0ePSN3IbozaumZoGRTjEGgCeMeeDvfUNNv
	DSVLiBIawf2y0gDDJUAO0spfd0S/2p5sK3Lf2OSRqvSpgmZvZ8JmqNhg0PagRbSawBNxbFbAyDx
	ujNusgovTUuGll7010PTF/hRsYWSMAjQXbY26yI+XVowGoBK9/WatrLb91lLdIMtLmaKsoSaGlh
	3OMBgLDJMmG/M3t++1gLbyAM0tc82RG7x910QvjTKPQqZwyXLEgYO86MY1qVAnhpvdg9KmpLT2T
	pOh5HFL8NAQVOdFCY/odKG6EQxd1Wfh8FOiRb+WGZx/QVHDxzCYkIcVuGyiUSBK4NA==
X-Received: by 2002:a05:600c:848d:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bbeb8eb88amr238189905e9.20.1796736503458;
        Tue, 08 Dec 2026 05:28:23 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:23 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 0/9] Fix GATT over BR/EDR
Date: Tue,  8 Dec 2026 14:27:55 +0100
Message-ID: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

We need GATT over BR/EDR to pass PTS qualification of a dual-mode
device, and bluetoothd only handled it when the remote opened ATT and
both L2CAP MTUs matched:

- the ATT_MTU was our incoming MTU instead of the smaller of the two,
  so a remote with a smaller MTU never finished discovery (2-3)
- GATT discovery marked the BR/EDR services resolved before SDP had
  finished (4)
- EATT was connected to the LE address next to a BR/EDR bearer (5)
- LE only profiles (BAP, VCP, MCP, BASS, RAP, ...) attached over
  BR/EDR (6-7)
- bluetoothd couldn't open ATT over BR/EDR itself (8): it now does on
  ConnectProfile with the GATT UUID, Connect() is unchanged

btgatt-client gets BR/EDR support (1) to reproduce the MTU case. Tested
between two BlueZ boards (Intel BE200 and Broadcom BCM4359) over BR/EDR,
next to A2DP.

Simon Mikuda (9):
  tools/btgatt-client: Add BR/EDR support
  shared/att: Use the smaller L2CAP MTU as ATT MTU
  device: Don't override the ATT MTU over BR/EDR
  device: Don't resolve services on GATT over BR/EDR
  gatt-client: Don't connect EATT on an ATT bearer over BR/EDR
  profiles: Set the LE bearer for TMAP, GMAP and RAP
  device: Don't accept LE profiles over ATT on BR/EDR
  shared/att: Add bt_att_shutdown
  device: Connect GATT over BR/EDR with ConnectProfile

 profiles/audio/gmap.c  |   1 +
 profiles/audio/tmap.c  |   1 +
 profiles/ranging/rap.c |   1 +
 src/device.c           | 182 +++++++++++++++++++++++++++++++++++++----
 src/gatt-client.c      |   4 +
 src/shared/att.c       |  63 ++++++++++++--
 src/shared/att.h       |   1 +
 tools/btgatt-client.c  |  53 +++++++++---
 8 files changed, 272 insertions(+), 34 deletions(-)


base-commit: 96e805a6b6bb052d4d2e3d73dc2b703f298b0349
-- 
2.43.0

