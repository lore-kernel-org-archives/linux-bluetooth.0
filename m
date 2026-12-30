Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632475;
	b=1kAEmQHhkLkEi20FibEm8VO2d2T5undOEyvF5giSTIEguW1LRcixl1ajtPB5sCCuPeNp
	 zMAC80M0npYF+OyuWlDP9c6GdsHMYig7m8/tRIgIeu+u9puCj4TAmJa/6wUJnaCETi8Sf
	 /mY9uauh6Xa9xrlaPSoQUbf2svYgxSKzX4cuGBzYtH8RBYZwiVNudtLsWnmA6zGSLiuT6
	 8h90pMINF8QSISrgs+y4ZcHhhP3GMGd4daXLOOfvlyf/i3NLqDG8TuILbKdw7DidCDVnV
	 TnFJVNKoth1N4fsdAT6MPmhKWw0FeHAc3sQNhcxBCtY6iiJyVNHfwxTsVsGi47A59zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p60Pa4OtvqVREvsIb8G1kaSj7ne8/phI8t9DLhmEemE=;
	b=3Bfu6bKvOSUY3ZdXCZ3X03TQDiwB2T13RIFHvrjAdLTLzxLVPulY3yAwwHbCgo+jWVyU
	 pKZaf6vAkOcHiCAN6RmzTWUNQmGLZ2l1/sAgcskpe4PXQQlftQ/cJS4NyOg5I1/imVCMC
	 nC/1ifqRyiVVpnhUhGyJ2NY9x8vpsCadZpifyN8wU0NsCtQFjEnj3P/l4fEixmtakZGWJ
	 X7xoT/b6N0BZSd1xorUTnC/BSSbVPviLCK5OsL4IdBgDy4kwK7zmxwQ3MgWYqpZou6tBk
	 RELW5fDlF3TIFMq5+FK1ZR3cqP02jYIWz/B2dAMvMq8k9UffW9ODhIstGhufMEzvLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDrtQDnM;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A69606A688
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A69606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDrtQDnM
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc0b9734bso3347175e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632473; x=1799237273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p60Pa4OtvqVREvsIb8G1kaSj7ne8/phI8t9DLhmEemE=;
        b=pDrtQDnMdZMAEgsDNDhhikfPVHDfaWWvqwZ1+8k0mbGkxN7rhQCh31VNPwBcNuM95I
         KJgvbPObbLVYywLrhmTt+Icq936rIdQv+jNFBQ6v70eY5Fu8NgFiMbPjkYg3jNefDWGg
         PV5gKxB58hzo/5praGmt/SASFx5Yq9A+EjyPhJkQI8T1DpliolAPt4yBw+FSlqqMGWR+
         vxFgmuUfJ29JL4pelepeYe8KRp1rG5AtihDz3rSxRy6eXRH42v2kxMQ6jr5hD7/6tqdv
         HZtvegSqS+L7LuTQN5/4deWUtRYaslNkTw0dSf9X74gi2k03yw24rlyRu0oCaw36/8ZX
         PaxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632473; x=1799237273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p60Pa4OtvqVREvsIb8G1kaSj7ne8/phI8t9DLhmEemE=;
        b=oYdDIrZz9jd92k2JzFH8yXZkWWrbQkPc66KxcJ+20/6gABvvtQeeGGVBBzjXrInS6f
         qXN8m+tkG0Rh4jBXZM49wmg3ej0ceI/UEVkiP5/Rw8G/xf0UUcZfbkKestZMASOxnhRw
         USBbtH+SeWVudEMdk7D8sZRPIg4o3YPAOiTccgKm/tKcupEmyNZHJ6hUXhWaEakPedhg
         xdG9GCR4dyqmy/lBElwLzymokasSU3quIpfEwkYUBtQJ7suceRaTi/B7nZI9GNqYZfem
         DNUi6sh+7IzqUPtEN8Zs2b2JTOEDi3vk0uEfVq4N84+ouSEk60270gLB5Y+3Z8QBh+Qz
         CH8Q==
X-Gm-Message-State: AB4q+uGETV2IXtWiapFid5Bqk1obqMLfVjt+r5HLacrWpcclcZlHV7Ov
	AQGtdv+2HB1aD/qeLjXdu6eCsFdwrpizzamNGrrCpSdisxcKrbWa65QJO73oIw==
X-Gm-Gg: AZFdTZdjIQgi5rZ/BAIKWkaUmJ3iiNfADPBHQrpkBLeYM+lRutc4LE7FDqSjqyHGs4j
	a4NjFNWjGyQHh38fpKDJCzz0IgSQ4kCcKp5mfjOwNQW9Zoj8E+MZpmSbZTlGiZzQjamPIEtCSMY
	+PlxaKBZ3zwiWFD9IymBwsP6n2migVc48Ojelppt3oqY7MGKGrKLN/F+NpVq80zL73XsK6Dq5VQ
	mbEQ4zAbGVtpRQMkrxJmWJx2tG29EdupUeCmI+CfXo1fgeidRk5uPXXiaFgBGop/bUzIKmuRRsj
	Ab8EUvxhvfZp/kX2JV46pxRkSJLbP/4+fkjcDD5OdzOmqg2FZ1yfM5n3dWlcFd1AoDaw0of1Xk8
	OjwVPt8OymLlVRL6nZvlTx+cbMnXlKgg4eQVtiJkm9iojvnfJ28FWdm34PKEwrY5w7o90Q27HZe
	C7ESUDO47B1d2jwTy8oTvG3C2Mg/rR0rJBPqU/yZZjkQkPCWlD12vXc4qWkuZrhDbAw8mbrVZUi
	zuyXLsozdh8Zq1rRBnrZWU3P3noSyoMTJaylp5SRBdtSo3Q381VhW6Mzue/Xs3im7AvQ2z3d+I+
	F2Gud0VLNBGOADpg0/547CXi9U4Q/9dBnaYZnH6zsTBSflj4A1aX7+Ee92nuvmXM/B9P/T5P9Qw
	=
X-Received: by 2002:a5d:59c2:0:b0:4ef:d9c8:f7ae with SMTP id ffacd0b85a97d-4effb6216bfmr40342490f8f.0.1798632473101;
        Wed, 30 Dec 2026 04:07:53 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:52 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 06/10] emulator/btdev: Keep the set of a train non-legacy
Date: Wed, 30 Dec 2026 13:07:33 +0100
Message-ID: <20261230120737.1566024-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230120737.1566024-1-rolandschober1968@gmail.com>
References: <20261230120737.1566024-1-rolandschober1968@gmail.com>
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
index ad0f1bd4f..b6ac31f2b 100644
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

