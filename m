Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713536;
	b=lxK2em5SCEEvSgmpc+QgxiWJoHNubZqnve+/Xi/wX4MvxS5CdxjZsAywttkHEvviuxgk
	 5xTLug6p22iaZb5CyUfaSrPIcvJVNxbTMsMEbc40ZziUAjTSzR6rNbhwJM3Mt8U/UDM2/
	 zohFoboIHIpB9+fX9nEt7pAVzNk8dJgRGNrtx+Xzzoxh/mwEdyBAwR6gmAqKoyAyypG39
	 wzOpNWaa8c9jaxCw6a2B4jOQ66xbCipwLlTAeCGmkJ4717Hk1dOnKxZ7wrasT1x5sUCa1
	 6q6O2RU3QDEjTbIEA2o+zQ2V/JS4ZxBTZ6rhcobrf6A+sXKJOeStL6645lNsniCjewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O3y+o6fujQTa1l72GM4H0/3wqtk3ICaB7IDnnBoHWWM=;
	b=soP73lxg9eU24WFy9WuPnBpotViia+NpJUCEPy6L6jHVWxxPFYCklOvF2j6IbznnKiZo
	 xLZ0B6CWh0JOFEcJn1gDWQs63C9pQDUr2W0ayGMg0CffkUkp0bpE1RbR4dbZoC8Mn3H8h
	 cxWWu4uC7ogR/sLlEiNZR2GvQVZYY6N1lq++ja3mvO5Hg+H6WGngEEsKc67uk0bC8m3EM
	 kDJLKRcUZC/Hx2muqonkTx0lp0Oz3S1fTyctlBWXGisYJq3l0Yfz+/Z5h4pDCNw28Z6Z9
	 OibZ9MTJJHQAOZXKvAXmaFdbtQ/eK8Rjz7sPFH4+YDqR4rMj+9Benu0a5MSZW9INWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZL7mSoun;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0629606A688
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0629606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZL7mSoun
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc0b9734bso4123515e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713534; x=1799318334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O3y+o6fujQTa1l72GM4H0/3wqtk3ICaB7IDnnBoHWWM=;
        b=ZL7mSoun+fjATprDPloo5x8zv3MrImYX4lX/MCAIq/hhbgh/raDnj+P3o0JPHhnZPZ
         M1SEIp365UotKkHk18S+/gefCYoqsdQH9wueX6tGEhFldQ27y/PzdmjDKmysK8TejDQ/
         Y/8SIuxPkMuKbDR9JyAdRK3Tu4ST/f8J2yRI2sbcvSPF11wdTGE4CBb2CUMSU1DQ/OrI
         EZp3uMxXhKDvYGZELnMhGGB585USYFAthJ26Cg1W/RG8j5oM8Rq5577QJPk51fFZ0Iji
         L9sWVpSDcbdffNwn/QWlp7akxkgAn4YIMwKWxTLzJ3TpbmFaC+o+7WWInIKlZCc6zFr2
         82kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713534; x=1799318334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O3y+o6fujQTa1l72GM4H0/3wqtk3ICaB7IDnnBoHWWM=;
        b=Vp5aFP9j1DDGDukE4CJ0Rgtlxbtzy1l5PfmrVfgcwBGDNFMjQCmLtyXsTIRAup7Jtt
         lQWUha/RBAQX7p2ssA0YFJX3QH+WFo84DhMF15v7oDwv0Qm3QlpcRQLYqTpigP28JFNf
         EBILW3pY8l3rd6z+WwvYig9rwhXwthN88o6HGibdCLR5c9nolnDWFIJVfZkmHhP6k3Ci
         JnoeVhc8V30+IdthwRddz4hjErQaPu2W25RYrLiMx92ruzylfK/XH4UMOA0si7mrlbuf
         ChgMtGzYo/25ygYoNzR4S54QQiDARkbkELRu99cTgNk1JjpFSWJdWH1b/Ofxo7CZZW0w
         GUrg==
X-Gm-Message-State: AB4q+uHupPXHt7Lo0BtHhWcfKF53oh35OLpABRb8s66aoit6zmqMivlr
	OFQ0w7uR7s6A3fVpMYXfk/HUqEya9Xo9P4wxZPYM+oLajxQvS9Wvzc5dJM0efcuw
X-Gm-Gg: AZFdTZezM0zWKex5P8NQBcGuddLP4kwbjdFq8Fd28B/9TyDascKS7uJFriph/MVxREd
	Kvu+YpZT7orv9W8jqw2rgQIQNxgcuEWXJuq84cVGbFh0RJ/+uJEllUHp9z7p5c8A/sTC1XulVJu
	Sp1bSai5c/2Hwj1BDIOcsBOInhj9rC8rr43af+34TxgUgcbAnLmXd1QLSeP9mSkh3w7r3US0xtD
	mTksqmNZ+znqvgC1aT0P94yW1AOKoHkpM6Dp+eCiAVlsFyd/P0lk2C12r9qHUo113N+n/hDOxJI
	AbW5SMHHPes2jWtpjyQfALbFQhztN5bvrD0SO0E3a2cXUDko+SEizEaIUZLX2h0y2UprP6y2oTD
	bFzhnuwXMh7ZphdyKvnkZF0W6uT5GT08Lj2a04ldF3oFfCZNbyXUmoLwfPQgwdssFKjbRBFKzE2
	iKTtOTJxRhFMJizeVw3N8RKjnUncGz+yurs4mq5tg2chWu2sp7Ytn2aQM7VAJytsiHMqTD8qpWL
	lROlk1Pldw/zZDKip68C2DWAbU4lTosO7yc0EdfVklm5V7B1s3/ST+jotTU7SeEDKjfgjSJvrY9
	GYiI/Y/0bSr6Of46Y5brcwC1mzvh8rWUM/Z78jub2xHG0zLA7a4UdI2VJtjc2HsgIewCGCmGi/o
	=
X-Received: by 2002:a05:600d:17:b0:4bd:d20f:7998 with SMTP id 5b1f17b1804b1-4bdd20f7ea5mr366243685e9.1.1798713534471;
        Thu, 31 Dec 2026 02:38:54 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:54 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 06/10] emulator/btdev: Keep the set of a train non-legacy
Date: Thu, 31 Dec 2026 11:38:35 +0100
Message-ID: <20261231103839.1924720-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231103839.1924720-1-rolandschober1968@gmail.com>
References: <20261231103839.1924720-1-rolandschober1968@gmail.com>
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

LE Set Extended Advertising Parameters is answered with Invalid HCI
Command Parameters if it would make a set with periodic advertising
enabled connectable, scannable, legacy or anonymous, as the
specification says (Core Vol 4 Part E 7.8.53).

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index ddf1502c9..aba7fa443 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5674,6 +5674,17 @@ static int cmd_set_ext_adv_params(struct btdev *dev, const void *data,
 		return 0;
 	}
 
+	/* A set with periodic advertising enabled stays what periodic
+	 * advertising needs: not connectable, scannable, legacy or anonymous
+	 */
+	if (dev->le_pa_enable && dev->le_pa_handle == cmd->handle &&
+				(le16_to_cpu(cmd->evt_properties) & 0x0033)) {
+		rsp.status = BT_HCI_ERR_INVALID_PARAMETERS;
+		cmd_complete(dev, BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS, &rsp,
+							sizeof(rsp));
+		return 0;
+	}
+
 	ext_adv->type = le16_to_cpu(cmd->evt_properties);
 
 	/* In case of high duty cycle directed connectable advertising
-- 
2.47.3

