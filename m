Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154801;
	b=csVNRMq/rbTLPamVmY3iOtNKtsKLDMEplwLhCzKFvY/d0Hp9LFhRkS58Z0koZraZIvqd
	 HLLJp1Ee1xoEUXMNKp91xyx+TjfB3RRmIvS9O1UlSORJq5BoIM8dHkd3HwuyCY66gFcUO
	 WebsP5jOd9kTWDya6GdjIc2GV4i9Ha4v+l4ceiWWmQjmq1qZou6m5sOgaXG3RExO1GSpl
	 NpCMW3TPJywL9jM199DZ9B9Rq4nBkyakVXlDmZTfpjPkXbcBRO7q9Foex8G0icSeFuc5p
	 u4iWgFwUIIKP5bwdkKP0owFBaNpvTBHvIPJvJeJL/TZbwJDJeYNjQS4A47WKu347q0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bjWj2kiFaR75PGy0gXeys0vt4BO3iA++ZM7Dw7mpSHU=;
	b=waB3FzoV4PVRpPqB3dZnMrBpf2QiDZnfsGFLQYRZVNx1l3eR0R92v/uvSLMD5y0VL49R
	 Sae4EGOH9Sh2LK3Lmn53yo1KDtXv9MquvlljGaWEGrzv10CIho2SBF0FyNDST8GvgyBuI
	 1Rzq5W29fhxyJ4ARiRHc6tCO1u2UwOQbxwHKk18aTcCgpGkzeFmKaxh83ZBPd33C59uKR
	 +o9jHjrhNXTHLonwT24cG6gRnNbWXhKG0+gAQd+6DnjGfrkSSH3oXZ8M6tybYg0mmepFz
	 m6wPfFKZvgPn6k8IFoePUkQS0jziYT+kVNzq/ZEx8vF97eqkXobwPTQJH/t3Ty+b8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=iD9ZAZxE;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9CC606A322
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F9CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=iD9ZAZxE
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491971ac844so10617016f8f.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154800; x=1796759600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bjWj2kiFaR75PGy0gXeys0vt4BO3iA++ZM7Dw7mpSHU=;
        b=iD9ZAZxEQ3ciqG96nKqTTAnmClty9HDu5TvppbKRFQjJrim9/z714/aJ2R4/7ZrOtS
         lmiUOiAeD6QWJsF1KECXxVxaPTOFkKeBhvp3autNf40Cr+zfETfajIszp3PdietzUI8D
         w2qCKPBnZSXyRvQN8WqkuhtX+Yxyg1jAvK26U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154800; x=1796759600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bjWj2kiFaR75PGy0gXeys0vt4BO3iA++ZM7Dw7mpSHU=;
        b=LPxsnO/+rDF9lYo9ww0U1/nV4s6LJGQIay8lImS1bAFzNHN1WihmU3aeyAm6a5KdVp
         pMoIwyY2W7KT4VBTXM0kC19kNu59dG8C/QdI584OuEZpOImDiuMuazHulxw38iH3lB2H
         G1GR5yGyRP9J3Bw3SyQmHncS/pYklV9fBJOmNJ9KYZEXE2fcxDAei9rbTwqY3tGZYtdv
         SAl3TgxOT7OO/+bNFQQDb1H2XfQMRJaSYaD+KxYiThcpm3qr0sv3Z7ytGvet8ybsgONf
         kPdQT4Bq44RH/fhgROYxAIjgnu+Y/hQrVcgmQjXlMyfOjm3ZlZUzIWZ+eFJ8OslpL3IC
         15SA==
X-Gm-Message-State: APuU4Z+ExKdVXOmYSrBBQVJ7oKWR/UAhrbBMcZrbSo5I9LCF7xAtgDD6
	qFnu+JuginHG6ZVdVGTo7ibJvWXdHt7LegmV8dLnWJOYAL68yY7wsMM7uIuOiwSGzQGPo23oDQ1
	eYAyG
X-Gm-Gg: AZFdTZdgNFOQJAG8NhDIVTVLj5uuX5M6goTU1KvKgtjeqwO4qj81WmF5FOzMJWnlCeR
	kRC19vvb0lDM6G88GimuB1mACaEfUYId52AMsTbJe/V8+tiWljRytfIKPVpoqcKVx+JhBVfBwK/
	/2PDDhhw2FoTeqFNOvFh3rjBaKLAqKgUNOOQQBmTHygZdGyoCE4HRSW1KfnDFpky47LyKxzTEW9
	PIe/5Jelgr4IPSIrIkl/A6+y7jX4CDH/Eh2zn3393741n3Vr8SIN+vFhVmDnRCDy9LMljSNln4b
	EMg88S5dNispmaLixHRiI3fQfQJ/HsHNwUX3OA6+R0cRekzTkE0X5+UPpLpQdh4J+fUIgRL/aJp
	oID2rqZSmFlIVA/9YpD2mi7lQD7zHo3RC7+o5DpGT2gAoky+OyKs8QbyfKy4KagH5w/YV9xNj24
	h3wnjJgpiyKnWXermg0O2FDfUI3inr6gcQY9d4hgJR5ZjMOQ9peyHMePySu2N9gMHpUiYmDtqWu
	oRvwGG+b6muvA3nAWRdFbcodO46mjiw7fr9Ua+JOtOGFCVUgiDK27eAc7XLXCWggs+RxMH0lis0
	j9DbMKPkADbx9swdFWRsQDErDNOobWPKss7+jAmqIXWtJe9m4Ww6JxErHQdcUtjpnw==
X-Received: by 2002:a05:6000:4381:b0:4a6:ed6f:7a6d with SMTP id ffacd0b85a97d-4abb1d93c3emr81456596f8f.28.1796154799991;
        Tue, 01 Dec 2026 11:53:19 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:19 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 3/9] device: Don't override the ATT MTU over BR/EDR
Date: Tue,  1 Dec 2026 20:53:07 +0100
Message-ID: <20261201195313.3564498-4-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
References: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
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

device_attach_att() sets the ATT_MTU of a BR/EDR channel to our incoming
L2CAP MTU, as g_attrib_new() did before commit 9d09a446ace8 ("device:
Use bt_att instead of GAttrib"). The ATT_MTU is the smaller of the two
MTUs of the channel (Core Vol 3, Part G, 5.1.1), so when the remote's
incoming MTU is smaller, bluetoothd sends PDUs it can't take.

On the remote, paired over BR/EDR:

  btgatt-client -t bredr -d <address> -m 48
  [GATT client]# services

The discovery never completes, and bluetoothd logs:

  bt_att_chan_write() (chan 0x...) write failed: Message too long

bt_att already uses the smaller MTU: leave it.

Fixes: e758ebb6a144 ("src/device.c : Fix BREDR-ATT MTU issue")
Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/src/device.c b/src/device.c
index 720b4af69..288ae92fd 100644
--- a/src/device.c
+++ b/src/device.c
@@ -6677,14 +6677,12 @@ bool device_attach_att(struct btd_device *dev, GIOChannel *io)
 	struct bt_att *att;
 	BtIOSecLevel sec_level;
 	uint16_t mtu;
-	uint16_t cid;
 	struct btd_gatt_database *database;
 	const bdaddr_t *dst;
 	char dstaddr[18];
 
 	bt_io_get(io, &gerr, BT_IO_OPT_SEC_LEVEL, &sec_level,
 						BT_IO_OPT_IMTU, &mtu,
-						BT_IO_OPT_CID, &cid,
 						BT_IO_OPT_INVALID);
 
 	if (gerr) {
@@ -6731,13 +6729,6 @@ bool device_attach_att(struct btd_device *dev, GIOChannel *io)
 		return false;
 	}
 
-	if (!bt_att_set_mtu(att, cid == BT_ATT_CID ? BT_ATT_DEFAULT_LE_MTU :
-							dev->att_mtu)) {
-		error("Unable to set ATT MTU");
-		bt_att_unref(att);
-		return false;
-	}
-
 	/* The fd is closed once the ATT instance is freed */
 	g_io_channel_set_close_on_unref(io, FALSE);
 
-- 
2.43.0

