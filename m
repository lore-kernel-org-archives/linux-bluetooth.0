Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735686;
	b=V6ADoXTkx58M5mTjqggzM0UY3DsVUakTd+Mml9m5vA/fWigVE0GblGKvGYq8xm/pb6Gz
	 SfXdU5rBD1+EWcWhMqu7GJhTzHVkjl2ZLJyrvSIV6Q0lsdYA19SuBbv6EbH9dzzMfhWSM
	 U7JkOENBuRszBD4BdyWvDJ3+MQlbqCo0KVa0M2f7MTgF4x47yFRLVqhe9nCT/8As6mAGS
	 a+vlUZ8ZfmkwBfJMOng10s7kkf4ThlCsTk7GeL0+rygVqHxSav+nDU2B/YhcBB7Gk777O
	 Hq7Egx1y2h5huhXRjXbaUlJvHFsJr3p++YwaQtsr3OqyT9vd5+WQMgbmIZioeOmkBDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
	b=bzp7ZLEoYFLEDI/H70eRJwfZa59KM3qL6UeimlrQuPvn980rONnOrd8immnOZ7gQyo7p
	 MFsCc1vIM+59C+9dx40Ifg5JkZ49qmowuGhwNe2UuWHn5tHN/vauDAyH/nga3a4auNkHU
	 eaMoi9MOsjUpHaqZSu1T+70WiyCvVRGaEAxk/rRdD+qgia2MSnSssn75IQ5VuDsSBuVd5
	 bu0CyTemFo9rlnfYlV9Yy2THbWYj94HrY5w4V7+qjtcCPX9m67uKbpeXe5Rur6wZrKhcH
	 WctPAuN9hl6sFD+j1YAJLknSiC1aH1bPCcXyL/u58dsoRco4kiSRaQhYRlHAQRyWkVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgrKGI3I;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC39D606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC39D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgrKGI3I
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so4066655e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735684; x=1797340484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
        b=dgrKGI3IZRydCq60/8QO6zgLVBaUoxz4NsgwagNLvErIhWTvgI61PGbHwEnvpjimN5
         5QZI3bmFp35A76sKV6Maht3AelVoeQz3ssmhHdNbx84V9kbLZtlkzA5Ph3P8HhWopwR1
         sosho4OZxwiN/VMkxNrJMaPu/JUBehqf3aHcTOGQw+zMLOQtmlOTMkgzT94shioUUtnD
         yy+c/IijsNG+gmsffMYO72ADO9+PaXoDAngvmuh1KLXpsB7AguAAhQIVlRkvlDE94z9/
         qupNkyBw1Laadd7npUz2jAFixOg+b2APSs8DYO1vdQQKFzr9XDZoKTqjcxadtx6DM6UM
         KtHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735684; x=1797340484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
        b=YuAADEF0bKZfqEyYwOdv/7yyPwLbqVdsl+urHhabi7V4T8t4mCAQmOFONLczbrf9ZH
         rbiX424ni3XoDVXKSATc/HIqW8hG9yXA7Ll8e2A5C5MLIC461m0CKhHxgHUOfq/wIRKc
         2sm0WKz2GUF1E3I97gxeWgDh28tyeZ1CEv3C6aHeI/Ockrtdy2C89ETxrRmQbxzGHDBz
         xrppuHeBCqvrdNxoTnITkGRlfPP9hvGrEnd3hcUCh7rY7Sq0635N40/JTeI9obanqrKX
         DtH3YRp0g50gCWXEjZRxV8Z7XW0afFvPI+eGuUN7weT4lzGiCO6ZTIRNLju/fkTvYJyo
         +jhg==
X-Gm-Message-State: APuU4Z+uNn31D8ZFEU4F7s0emoLLF+hIf4URvxlROLsPoqQtimuoj6z6
	KNGj4C8Rfk1Rk7Bvk6th4sKiiiyBec9xg/A1zLmo9kPXe7eTRFaSoeZT5f/xm94z
X-Gm-Gg: AZFdTZeDVyzlY5LexiO2XG6pbkjNsvRH3pd1jUkaWfbli0dE6lslM80dxOMGWwU/CU7
	weKg3CrTMGQ4h0uVY+iXf8GEKiJ4uuSmqzaHgNsIi3J70mAf25n05L+H5j6iuICr5wcT1d2kKHb
	D/Mh9eabyiM5jyDelJptW76O1GjyvvjoL9EKHHOe9RK8rTvyTqNUHxMi1m0jdDb9gtltmxLHKgX
	OfUXX7iKPTR3MQSkplzU7IHZVtJ9LGsN4c5vaus7AgJZjdJ9+pYz/yTNehqcIgD82ijMT/Q0+5A
	SN12B5AWo8KU1EEIYM8XXP5LeshofyIfZO1hlvttYl/FOOjgAGOYuyZcKpYCh2cc5FjMc4DVDn8
	8aw/lUNHllXu6di3bU02Q0wUqF3Gn0fKJ/wQKXwffR/+glFq5ld4ngeb7clq3xWRD7C659+u1Lo
	xu1jDXM+3e8t/i9kYrUz5DoPDIigYsu2HeupDOG+YDQWx8n8tZS3PAJp3GU8WK+gDxQQKvUCoJY
	HGiw0nj3xzF2OKIm/Cpbq/WlSJW/BskRvJvnwj2/sPkhY5Ou8AGVWNpOqq7oXFFHtSU9+v3zioG
	PPDgsRLPSZ/ox0NOoTXjYJ+6yRgY/JvSosYhX/ZiawPpIukZlQ==
X-Received: by 2002:a05:600c:6c05:b0:4bb:b39d:d447 with SMTP id 5b1f17b1804b1-4bbf10a4ec3mr149260955e9.1.1796735683466;
        Tue, 08 Dec 2026 05:14:43 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:43 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 12/13] emulator/btdev: Keep the set of a train non-legacy
Date: Tue,  8 Dec 2026 14:14:20 +0100
Message-ID: <20261208131421.363040-13-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131421.363040-1-rolandschober1968@gmail.com>
References: <20261208131421.363040-1-rolandschober1968@gmail.com>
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

