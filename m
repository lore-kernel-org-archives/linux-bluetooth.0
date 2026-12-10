Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900236;
	b=q8BkkV1UkAArU40xF+xTjwY0JqQEDYeifscOXq+yaMNGFBMCVhX/IoNMwLFulGzJAtkz
	 Xey+X08ov+pMfy4Tm0KPSVZyWCYumRLtB0UTRPYRcxMJ886L1zSN5hwAf8mL1ma+LJ1X3
	 D7ju+oM2d4jtKLkfAoeYIxZq88weddgv4W9te5aToFlbkoZpEcrOm87IajRnHPYUlcGJD
	 wSUn+u9lSwfUadRMT0Y5MS7aHtMQysoBvI/NM44Fnx4r7QTrlgXL+05xWHkE+ofbeg8RY
	 lrJsxNv/O5IOFf0RElkt0FUA71fMVwhv/uC4zsTJtTQ+sC9YxRAUtxEx3xijcA9BPWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VuxeuWQVbFntgF/TrkvWSw3Y9rpQpmUKY28f+zFGtPI=;
	b=ULdZPOUUca+SFyAcpSBs9AjrmkT89OV/ybcpzSEn0ykZyTEcER/YGCybJ1gfT/Ure9oY
	 Ly3yG5Z8GUt4FP2pyxQ0V/pAeMn/iYuPYL1T4Rc/3HfaCQNyDctwLsuwbuOJ7OqlVSs1Q
	 0qXQR6caXbsjDPlNv5dQDGudJJPyFC2pJ3lX0MTGC32eZHcOqwSaeJCAL+mxQkw5vW0EH
	 tjNh2kS4bm1uvZQr5b2unUtVcJ8emvDljVAqCgWipLoMPJrOSlLntWBu0FwybGJ3qNh8C
	 0pdy37TRfH2VdLZU1tdmQgKgXDgije3RBQdy7uPvAxwXswvzl6HvV5CJHUhM6GdcHew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFaeBRi+;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDBA606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FDBA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFaeBRi+
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1384174e87.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900234; x=1797505034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VuxeuWQVbFntgF/TrkvWSw3Y9rpQpmUKY28f+zFGtPI=;
        b=eFaeBRi+nfLrLCM2msLyxbTE4mDZEdtSfymbagCzFoI5CsEpWgQ3XB4okp6208D7Nu
         VGHveRFv+/BKcjNmsnNNzi/qT4IU9BSE0uQUHR1xEpXyUHC9CJWDsefQay0eYy99ELuO
         1qFKqUnd75V4gjDNmhgEBIOEb5fCFUWWTpa5MgDwxfQ0qeuBIUAh1fMCopKR48bIH4AA
         BMI26iNk0G74TEX5jozk6dnT1iIZqkAb+XLrNOMpcd6/hp3/q0p87O6aFb9izAa/+QQk
         JdkiVNuPIjTU8c/GCIz2SUcNvFfhMQZtjVQKwWrfi+WN64H42d03GBpUJKiCBqovC0qi
         Epvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900234; x=1797505034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VuxeuWQVbFntgF/TrkvWSw3Y9rpQpmUKY28f+zFGtPI=;
        b=Ho+VqXX7MMQwzh5eEEgfa/KfC3kKFoB2avpqOoFlhzC5tN2gfwxgVAJdUVXkatE/Vg
         Bg5eTu7MsS0Kohorm1tK9uzKpEdLB2w87zO7Xjyjeobl1xC3ewMBNi0/1hkk61PrSTAS
         UqV+WsWnEWJcUtn/ndS0tcfozxTBOy9hJUo81Y98QSSrXfd2LYZ95Us812tDsS1gKCbh
         rktzcXNmAhxwcvJC7lWn2BW1jgGgWnGEf9RDA8vu06jUB1d/MdZw1bSamrnDphmcyNSg
         5TeZ7LGlTeRb7RVo/EQCCDlUXbPfsBxBFWK1h5jkEuKlPWEgiZdCc+2Yji3o8I+7uCEC
         iQTA==
X-Gm-Message-State: AB4q+uHGPJyZL3ZPT6aF6lauQ5zNbwhJs74wejoZcxndcnwgzKk0Sub1
	vyMJl3JrF3+5xfaWkmKqc6kXVBdg/3TGcRfBqKsEdmcIHFWRqwm5W263ZXD65A==
X-Gm-Gg: AZFdTZcyNjrELxfcYeD1XXqcHBXkGGs6KLN6Y0MHmWYNbRhu0AktbJ3X38juIeMzBr/
	Ujk/VQ/zv3ZWJi4cByC5foVlzaoFRKfPpBOlu/mJz+GP4HVkNeFr0LgpouzfY1o9Ju5NDsJLpNn
	t2MGvGylz0PCi39Yw+iyZrQtmolw/218soN293qhWqR/4GohhZpFKIIDNyEjdZzFqJ8xFL7EZj7
	Ls0ytzLSCcSUwgFUlrIo5dajW58Q/M8YJZUByH5soyftwpWXVBziAOxtd0Aluny0xZf7p0oxaqd
	FzR7W3zuRQO7Ehnt8UVea6ehD4cXWR3zI2HLP0IzNBH2z9JzycUGdAUHStiweULLOTPloOhL3fa
	UskjycSMKnBhyARwX3Wt8slFiXB9704xeyfjpH2kMqjZ1C1BpcRbzXeecOKVWTM6S6TW78VnWrM
	tHZ9pEL1PU9XmS0RS+EMuBXE2jY7x6PyzaW95sAnYH0HY4SkYKdGi+w4bU8UrwjXCP8nFyMQ7aw
	g4X1VtbVXzDuq4/J12/uiAc6ALL1bsz5mAj1NY055MX9TE0vNqn418M504yYZWyMCqy98M7/2Rl
	5jnuG0kroZoUO5DI8ljU0h/YnlOCJvtlsOvaoAMeMJuFfhZHx7HuU7U49IpD9r/vPPUwm3b56WN
	zhSI=
X-Received: by 2002:a05:6512:32c9:b0:5c3:9ff6:9b7c with SMTP id 2adb3069b0e04-5c3b4c736b3mr1233925e87.45.1796900233993;
        Thu, 10 Dec 2026 02:57:13 -0800 (PST)
Received: from Qliphoth.ad.rema1000.no (122.0.92.62.static.cust.telenor.net. [62.92.0.122])
        by smtp.googlemail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2a0fsm1144747e87.58.2026.12.10.02.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:57:13 -0800 (PST)
From: Joshua Krusell <js.shirin@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Joshua Krusell <js.shirin@gmail.com>
Subject: [PATCH BlueZ] policy: Keep AVRCP connected while either A2DP role is connected
Date: Thu, 10 Dec 2026 11:56:54 +0100
Message-ID: <20261210105654.51212-1-js.shirin@gmail.com>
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

For dual-role A2DP devices, a failed connection or disconnection of one
role can disconnect AVRCP while the other role remains connected.
Subsequent MediaTransport1.Volume writes fail with -ENOTCONN.

Keep AVRCP connected while either A2DP role is connected.

Fixes: fe4cbedb1e08 ("plugins/policy: Reword audio policy code in a simple plugin")
Assisted-by: Codex:GPT-6
---
 plugins/policy.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/plugins/policy.c b/plugins/policy.c
index c0004e743..790e4cb9d 100644
--- a/plugins/policy.c
+++ b/plugins/policy.c
@@ -382,7 +382,8 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 		if (data->ct_timer > 0) {
 			timeout_remove(data->ct_timer);
 			data->ct_timer = 0;
-		} else if (btd_service_get_state(controller) !=
+		} else if (!policy_has_audio_profile(dev) &&
+					btd_service_get_state(controller) !=
 						BTD_SERVICE_STATE_DISCONNECTED)
 			policy_disconnect(data, controller);
 		break;
@@ -566,7 +567,8 @@ static void source_cb(struct btd_service *service,
 		if (data->tg_timer > 0) {
 			timeout_remove(data->tg_timer);
 			data->tg_timer = 0;
-		} else if (btd_service_get_state(target) !=
+		} else if (!policy_has_audio_profile(dev) &&
+					btd_service_get_state(target) !=
 						BTD_SERVICE_STATE_DISCONNECTED)
 			policy_disconnect(data, target);
 		break;
-- 
2.56.1

