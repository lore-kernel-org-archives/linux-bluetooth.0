Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807110;
	b=djLKbd+EeYiaTZ/iAJMXzt5+OVdRAOreracseHR0YwpjwG7P1UQ8FkOOGv7vPb+XlkPn
	 9au1mdhJMiLaCvrXhvqpWc+71q5suGyumy3Bs2GDhH8mh0WeIY5tx0n/yex8xVl+fSjFA
	 IWXoW4c1mEqvhtLKUhLNQn74q62pghDuVXJ/CiUEviC6hv5Zb+9hJyr2VqjZ4UMfm2/cU
	 GYlrbsRooZCRtRI8bGOvVBle/Tr6u1XyOjDmw69XFRDmIgJEbchfoDR2YuI3eF51kqO6C
	 VQjp2j8ejfpPZgYx4RzI7DMBOGV9ybJbMr7dIdYocviTPbMkTIpjOpXj/1rEYqEEn4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
	b=Slr5EWgeFKDm+NOnEHUDVIdVajhTUYRKY/Jc40aED3BTZcYQc+r8zf02q12vSg/uYr8W
	 wikLDQwAPLrCI6LMxgu7F/s+oM5y2ufr18srZUSJ8Qz7SwPRz6l+RWdX2RpImGIU9GabK
	 z5BZiQrJJ6a/14k3VudDi7YsUl688yMxmgTLTBbkM538IyiCfHYkH56BiKJhKuiljwe7M
	 PYkSUJMUgta3tthkS1XxaPlSEZirIpLvAzWECLRKoK8HIXDiK6FMO+GD0hJiWXGCpTAoh
	 WzSQEgRzkq+o2eRor2/Sd5dk2ycTOoM1gSuC4YSMW/ImTbLV0Zu9uPXp+XNHh9KeedQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWd4I1tM;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CAB606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWd4I1tM
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4dd794ecbbbso37611f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807108; x=1797411908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
        b=zWd4I1tM234gnWgC88fQp0XH+CNBhvSVlDl4xk/zRV1+EUFQq/1kx6fhvdT+2gSl0+
         Y2BJmw7NNu3D/UQ6KsU8l4B1ci2W8uuUEbTv5IwNrdZNxjJSLJDZOV52QBI9MVqtIAza
         CKSDg0HISbEpYRFBxkVrvPQaTCQBNP4LOvYH5wIHk3OfYWna1di1NcqgW9UlchZqoxju
         vPB+2biY3kPzPrgJLbspQ3V7s6z5UC8ZdBuPkSMBdP85uM4tOfIhM2EHPds79zpHT7Ck
         FTEQd/qNjieqhC4E7pmWcNGlaQc3SqIZovVJ+2/+Uk4ycj/BGUbALkXShGTxE9qWb3b7
         8IVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807108; x=1797411908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
        b=EcNULZZR7BjRwmiTYpjhngU9KfhT98hzKND7XWib+1+XBTVZeq0j3aMN4mq1IGocmQ
         icHlZySdN0jVnb8V460yv/Ffo2SL6jYMAran1pFyo2yiV7Kb83sbuhH9XUwYUHLYaFEs
         0Wy2qCbTtdrbVJZ4QOcb8K34TYVQzDZMk9oQJzoppwHvOiIgUlC2j7d7dAlINSv4o5S/
         VkSAw+GCGY2zYL0IlxxIUYsdPJb9leDrAPxnNFmmr4BZPbLa4Yva3z5psPv9rm3xOWXA
         b6anWC9LtIHe9cvCikuHf+iBplTnWExi/MFLqVtq2EePpXBkyBa4T/2nd6sfQYsxWoqr
         oBjA==
X-Gm-Message-State: AB4q+uEnAOdf5VmXYYskoIh8dzzl35RGy2uDzWWH7gkEzeUoWGPOwR5K
	suP9gzgsTPDn/Pb1dxfTaLyZGI3caPpl1uVe+5nQCy/zZC1lp7t8DZOrTDKCJcGtJf0=
X-Gm-Gg: AZFdTZfXT0UZhI2ZQqUjkmGIIgvPNt1mPsR4tBXJ3BphteVnjp9fLFMqJN5k3hBLj+C
	tHZLTGY3UGPyIz5g90DkdBydkv8h0bVOZCORbVSGOpPfjhUuDyQ/J/IZaUbMOAU3XwGRTrygswu
	tgihji6AIpjAE8viRmkvdpvSUF5p5uZm2s4Hr9pvq/QgcydpUp5zDFmlTuPzU6dzwz0f/6TA5jB
	Mr9FB9X+YyEASTNI0feMiEEt8joUwfnpHcBqJb+ZY+DUamm+CsVXSPXJjweMx9r1V2XZsMf6qVC
	z6fsZkEXQOCINKIyf1Z48iGyxIUNE+uDE8n78+WHBhG3DFypTYQzbzD+tvln+sG49JE3PqVlrvZ
	D5E3M6ZJntRNSKNPWkQ8y6kt40v5/0jkP6qgBT7QPILUMXOhRgDEaJOMHs/cwCDBTTijr7PdvJH
	b0illeDe0e7tS+miW1PII1hNba97TSue3iDdRMcI8+mBTVisnMKAcP1Hx14iK4RdLTYnxMmMOp5
	Xu08jQBWsQG0Na7AqjFnTSrKkSCKNEMbDGuQmyeJcs2tXmHK1O05iwvxrRFrDqhWc24Hs1kRv5N
	ajLvkyB8TT0twaodWgczy3LyGAjos/C+nNI=
X-Received: by 2002:a5d:5f8a:0:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4e0f180675cmr1017697f8f.0.1796807108142;
        Wed, 09 Dec 2026 01:05:08 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:07 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 12/14] emulator/btdev: Keep the set of a train non-legacy
Date: Wed,  9 Dec 2026 10:04:47 +0100
Message-ID: <20261209090449.175073-13-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090449.175073-1-rolandschober1968@gmail.com>
References: <20261209090449.175073-1-rolandschober1968@gmail.com>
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
index 31fee28b0..4e8d7a907 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5641,6 +5641,17 @@ static int cmd_set_ext_adv_params(struct btdev *dev, const void *data,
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

