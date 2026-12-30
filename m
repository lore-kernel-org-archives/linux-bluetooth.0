Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675137;
	b=SUK1aj0yhHw6Q8dkhZ7LlLJcKlv7PXk4eqtt7DLkG8/bvZYIcdgZ5cjNlaAJeFgRc2pt
	 vLxv8HKYh00Jr+wW5gSAZ2ftAFZSKNW28+IoPHH0UELtImtszg9bFPs7ftiB0SF+ppm+H
	 JBS0og4p6abFwJ1ozJ0UtlhMq6V0XegTc/YjsT4tlOb5x7NpjWymD/4FR5RLKZKVSjIJW
	 3gzEfiF/1AvBRnlGKeJ10ygDRseBxa0P37DYa9to3Txa5GsP+j39LVauHOq5t2S2vyi3r
	 CzXaVkUTrthWamXgALpCbGQ1w2VGnaziC/PJX3cVkXIBQJ0LXyZlfR5IcUUGFxeJl3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3fCAvlm0vK2hLROCbOoCKV/dOJIDJ0eJdB2LVFlIHNk=;
	b=YWYSziMj+1s0VOzULNAyFlyNFPqrz76Askv1JxByBajMy10QJ8MxRlUqMnuM+KlD/wsl
	 g1tXfKYdMepD221NK1Zd1qls8bvoz8PrL05pGCXL7NlPNZt2tO59hHpjPfEjz745pHNqh
	 L2wRCrh/LGq3Pa4KDqQt3TJ3Hb1LVixScTEIm15fy4I7iMrRjRf+gBmCRgyXu6EExR1z1
	 0/7cC1bpreksGoOIBjgGFpJDMfUiwiEt0gxPUDBhvxGgoVXbejBGa/LGARjP6XxEOD2mj
	 W7Wh37J1QHdoGr9L4IRoFTjcBH7S3M5w4GLVywkonZm8oktOrSJ7zYUDt4RxN33vjHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSe5cCQM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464E1606A685
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 23:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464E1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSe5cCQM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso794465e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798675136; x=1799279936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3fCAvlm0vK2hLROCbOoCKV/dOJIDJ0eJdB2LVFlIHNk=;
        b=nSe5cCQM4A9L+BVqEYkQiH3TgFLHv3Lpk26rkthMjNUIvNcEYfjwulHQWd/Z0OQ0Af
         /uZgbTDQCXiHr1b5hM+345NFNSQlgjG/iGMoOGCGYtbn1tU2Vd7bnEBs6hQkQr12e3T6
         eyladLFNrK29CK3pBBiwwmhEaiHK3mq7fipp7kvmXOx2nMo3ijqynXSiUohiG94N1VOm
         6x0OaQFBKt553cvZsAtEaBAIKwUNGeBBsQQVF6sXcGVUSbjVr71phhd6Vp7VcV6UCpIy
         c02YD/NHkiC6qUdyxTq/acPAMK+HjmTUsjpsxMeRbdr5y+MWHzX7HVfjhiBUWaXEwa+x
         xYgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675136; x=1799279936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3fCAvlm0vK2hLROCbOoCKV/dOJIDJ0eJdB2LVFlIHNk=;
        b=TPzeI0ptkvy1nuWlrZI6VxVWJaD5sJyMsYeXVR2Kp/64fW05fT9O1Lnj+M7bbb9CGv
         sAkF6a3qBlVEO4Y4oE/6Hx38tktx8c6eE8nUAgwoc1Ci7XMpBGTgZ8JeeitNw24UODxq
         Bmfa1oZgEwsVIGgEAIX3hd6feRJtqsR8ZFI9/lIRYjnIE16GClbaIwnRWx0CeKIZHXiY
         6VFJcH2khFW5v9njhEGfA+djKhum69fVOJwwtf7iiSCXf6R7abQd/AB8pl3s2h5oUx6h
         ptzGpcfwixXYU+CThxZwRppwLwJFphA9KriL7Tg3peMajiKmJtSFZnX7e1n3dukpF8Jo
         yBag==
X-Gm-Message-State: AB4q+uGizmSkLBn9+4mFfmOfM//9tPrPUWd3wRiF61jRuoBrvvbPsSoA
	BZx0V4ZOtOMik/HZFJaWmLUr5aH7L8kZA2ZRt17swu9zqkWoZxQbD62LAA6hrzg7LmE=
X-Gm-Gg: AZFdTZfhTsey2Twt6Yirldku3RCKvDPDl4gFLuidjyN2SSuPxYs30eRScvu2XpD3OHp
	Ba8/ku6s91r6a5JR62OUycvHtwd2nie/zz2weA44JeC7ek60ztae4+oI1HUYoeEg+yCC8olHMcV
	k28fJV5FBKJ3U+SajUmpqZi8MqrpgCRY/KfAPy28Il0oiew17iasGpRfOJ7CO5K8c2R+RdvEL8m
	rypXrtNCYBX0Da9gCI5q2D20G/WxTaQPKYbpErdsklGaWrulrptln3HgUB4vvV8DImI1wpHHLQt
	StsHxIzQEdYc63Jr1ThkZ805VmUgntZpVJS9Fh/Zt907yeIUNuZZTBN1BorQUMyeMKdY8UxOUd2
	cMS+r5hqhqemKru1mIxkt7vBO+nm0CSQqL3KSLhY3MCcBldGOBnn84OWHHbirrLLjx23L4XpZEd
	YsNSu3cBs8QrisHbdw+Y3bV/fHYggorDCLXEwvz3+hgZgnPVplvQlzALCwiV7MonDDSGvLjMs1S
	uvzNNhpXx2QSIuBeuy4f/g6BF3PO9FKBKWSjmrm4BteONXtEKbz/y1SNSHjv1g2WEEEoyrWD5/N
	UEM6N2m3qIUtCRe9QvI/wTCb2IuOBhJWvUiGqLMvfat+loFoIPguxSKyutAMJzcM4MeWp9yRQLp
	x+ra/RvYtxxlEzs/Jo0+r60Z5sPFTjXfe1iIK2WEQISmmEO8zKwH35g==
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr341054545e9.9.1798675135518;
        Wed, 30 Dec 2026 15:58:55 -0800 (PST)
Received: from laptop-noidea.tailb97658.ts.net ([5.253.4.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm872603555e9.3.2026.12.30.15.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:58:55 -0800 (PST)
From: Juan Gallego Soler <jgallegohijo@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Juan Gallego Soler <jgallegohijo@gmail.com>
Subject: [PATCH BlueZ v2 1/6] shared/gatt-client: Fix starting queued long writes
Date: Thu, 31 Dec 2026 00:56:43 +0100
Message-ID: <20261230235648.13741-2-jgallegohijo@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230235648.13741-1-jgallegohijo@gmail.com>
References: <20261221120338.89899-1-jgallegohijo@gmail.com>
 <20261230235648.13741-1-jgallegohijo@gmail.com>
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

A long write requested while another one is in progress is queued, and
started by start_next_long_write once the previous one completes. Its
first Prepare Write is sent with bt_att_resend, but the queued request
has no ATT request yet (att_id is 0), so bt_att_resend fails with
EINVAL and the queued write always completes with failure and no ATT
error code.

Send the first Prepare Write of a queued long write with bt_att_send.

Fixes: ebc08d9423d7 ("shared/gatt-client: Make use of bt_att_resend")
Assisted-by: Claude:claude-opus-5-5
---
 src/shared/gatt-client.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/src/shared/gatt-client.c b/src/shared/gatt-client.c
index 2870d5445..ec9287888 100644
--- a/src/shared/gatt-client.c
+++ b/src/shared/gatt-client.c
@@ -3439,12 +3439,27 @@ static void handle_next_prep_write(struct request *req)
 	util_iov_push_le16(&iov, op->offset + op->index);
 	util_iov_push_mem(&iov, op->cur_length, op->value + op->index);
 
-	err = bt_att_resend(op->client->att, req->att_id,
+	/*
+	 * A queued long write has no ATT request yet: its first Prepare Write
+	 * is a new request, the following ones are sent in its place.
+	 */
+	if (!req->att_id) {
+		req->att_id = bt_att_send(op->client->att,
 						BT_ATT_OP_PREP_WRITE_REQ,
 						iov.iov_base, iov.iov_len,
 						prepare_write_cb,
 						request_ref(req),
 						request_unref);
+		err = !req->att_id;
+	} else {
+		err = bt_att_resend(op->client->att, req->att_id,
+						BT_ATT_OP_PREP_WRITE_REQ,
+						iov.iov_base, iov.iov_len,
+						prepare_write_cb,
+						request_ref(req),
+						request_unref);
+	}
+
 	if (err) {
 		request_unref(req);
 		success = false;
-- 
2.43.0

