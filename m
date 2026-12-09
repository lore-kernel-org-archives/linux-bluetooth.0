Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816542;
	b=ntxPAlAASk+stOvaxGIas8UzD13v8JoTqB4hYFBxl1eBaVC7r9PGScUWSZaUiP06nLTY
	 o5N7mRX1Yrvn4Zn4BQ1vCu1hn5gcqdu/5gMmpgMSK2dceCTY/c93xKw29iV1B24AYMA5I
	 kVN7kdk7e52brzkQ0psYTrSGRdHrQCUOwmkbnBaJgwJPSGtT28xr61qIiYTYCGRI4Aemx
	 RxNoZ4mTa+GlUUTQl4s7lFCX771P21EVyRt/tNQLU0qMgsoxYQrfxips0z4WkQtklj+WP
	 JPyuTUnMV/+SF0ZO2qg+6bqnPgfxE+u3nXGZqBPv/1jZG+CDWEG+spJNAB9if1G4EpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
	b=nYOeboPPRWdpUcwVEl2Rx7BtQyQr7TZpRbb2qQZCls0CZH2uOkLhgAC0vpM/IzDr90XE
	 bwwREnjJl7/UcGVLFvxHE9kZ93y/oDvE93N163Tyb2Ky/ncBzm4Q/8aCqhx5pmM49i1FZ
	 wckJL23T2DFhfciUcrtXwa0feR1/72fpjcoK9OaM+TV1SSfveBvGFtHIMqER7TWKKIAza
	 nq3aN6w45gyUA9B0uWrqv99h5NopECwv4j14/6NRllfV4/176uO6cR/86Qm53aYSNBKop
	 yu4H68vY5U6rbTRoIq5esjjF0+cBtWY3yGXs17LNXLJF4WYkIAZ4sMD7xzX7yAcZJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfFxtMTb;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5D3606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfFxtMTb
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so560685e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816540; x=1797421340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
        b=WfFxtMTbPCufTMpKuFsJsAuLhRI722TMav2eJKBBD/PiiZ1QZGxc68xuQs48NDHrup
         fF6tq4ncyQXaZkjoNfNFpZn01XMr0F4mtKpn9SSzQlpivadURcVhpuH/GB8lP3ziAIBc
         w8x5CZT/lIa2wka/e5keVZdrHJtLV/I41fl0MKBg4SVYRxB2D1Ohl5XnBnTzwTPDIKPz
         WanRg9k8715yXzSdKbwCaI/OpOOX9IMz2S6vfcBD/r5c7FIj9FkAopf4D2L1RBLmwdis
         ETpAQlZbX+Wby0dt89ASQKF90kXxO+XC7aecBueWS5VpNP0okg9zkp1owekpNO5n6KxP
         v+TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816540; x=1797421340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BTAH/svH482BhB5HbWWWMZcCgC2S0uikBEf4WR5EQVE=;
        b=MIuJZ3tOXIDOgMMaoKi93X9tBVLRH72lye5mSeceYRgqcTgOeCTFvuWMUd/HnrTbmW
         VFVNZymZWqKUhrulb441uqv3HZdRTwMLe48o8WBk2hMzKvD4xT94gIdkTcivholGODi8
         vyv/rPS0kUjRSem3Wk18dpdSqbSrUGoAZHp0+RQegT+TB9eEIydW9QBioh85B3frK768
         g9v0B0xGJvdBE+XHxJHQO9JKjQj5NAE5seCrStBIiaLL01bp4rJfhi0cbztC3kLJpgyr
         21nrFfc6ZCSGXi6R+wy5fLQZ2zRbMaQQZy31TUG+bJ9+Bl1yXycWjWhnCi7y9m140AZ6
         Hfzg==
X-Gm-Message-State: APuU4Z98ok6910kKPtOR9LPs0SA7TDzxj0d+wXw2UJfQ4B8tLKvzSSQv
	jtUTUZfY2Dpooxb4vizuyorqPgDHVzUVszhpj7U5wMOoN6Rn3re0qIVHjLscR6rR
X-Gm-Gg: AZFdTZcIPkXf4cYA5+lHFv/9GVIOwU8iiiN8DyJWTnmRuaUIzYu39EPb8yFhCUu5uEh
	9kiONWsWZScUU6DRpQ1WgmMyxwMVvZAYPPte7fcKu/J9ZWf+gXQhfOxhyVwRf0dC1sQYJ0w2eAl
	gdmdqSNqGVBDO6S0ZT8knc38r3O7GoICiqL8yT0jdMJzg6OWPWmG3gMeoM+uljKwC2618/1qFK9
	8lGsO54JXvlZNvQI6YGlRqh4WzkReObrym/ALyHk2WtJBzQOEuSqRbeoJx4tx7id4QaQqbB2r1F
	Wr0e2pEyqjrQlvAl2vYd1kKrg8H71NORJBGNdd403jvi01qwWqJuH40NoFIMpOdE4GAXiEuZadR
	487rWZ0rUUbDs5rVH+OXbEYeUh4fWAXExxT2AA0FJtDXn0eZQwN4eEU2ls29RRAbJ0tO9A+RM0b
	cvgG1P9xSv2Ynas6Tn0HFpVw/nSvQeqY6nu33/yKJaWuTA84pDip6ZO+k36VksS5CTflcLNlblO
	7G9pRhPzRy/7G73PeTSZSpit8qOUrQMe/PX3JGsYsCnCF9dlh5tNGSfCCx2XGvLH1/yDmKSn0FM
	HhwFuOQFcUuXv3RJSPnA0DxZ4hTrEGkfE1JbsFL9rueAlm+nJ5Ae7A==
X-Received: by 2002:a05:600c:e557:20b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bc11ef00bfmr12280035e9.2.1796816540072;
        Wed, 09 Dec 2026 03:42:20 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:19 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 12/14] emulator/btdev: Keep the set of a train non-legacy
Date: Wed,  9 Dec 2026 12:41:55 +0100
Message-ID: <20261209114157.419428-13-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114157.419428-1-rolandschober1968@gmail.com>
References: <20261209114157.419428-1-rolandschober1968@gmail.com>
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

