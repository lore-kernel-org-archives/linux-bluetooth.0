Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821014;
	b=HpXI7fj3SsSSsytSvdVUWTgO5TwyI9Pyd/fY0gaHyeMPVK7n+6AjbqmlrgOzJcjTvWfC
	 YZvkpWgKVLBMA7nrM3HhBAG35X9NAVq344UYStSWV2exUyCid8PV6Iw+eJPp0DN6I8KUY
	 FX/U2ZAT2nAvQn1cFzcoyg91JNbqzjyqPO5VZ7TpSQbdIp3Nw4b8C/1m06/qOl/dPH1G9
	 wx3FMjBQdk4WRtApiYbXuEoU/QjMzlrWWibvVs8uLr6Mlmjyj8UgGIIx3xZuVZVjcsV+W
	 6mzoU/3mYEiu4tVv1cAwh89x23nA4hS4tkqsMDngFngxDX5FD5BgS9+ubekKa8VZbRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
	b=S2xIEjCXVY3iqhJjkMYgkZY6t+gp21srgw2ztZK6+VkjaCfCSKrv6dLzLkaPq9YrZWJ6
	 xsAuSTg+mAKX03Mp1RuU+DRLFKd0fNPzkM4aUAKoWGcSA/ZvP/bEsKF6vB8LT+LpWK0xy
	 e0orMnsgane2IDZvS92JwbWZsAT6lpIoc6/J9yPqKNarW0eRD1HSU43C2qM9PW2O6OvuT
	 v6NIuxRLnDhrrGOTv7VpMRXa15jxJKp2guegIuyDwN6ttetvUru009pFUykZiKdR8OA+g
	 8L7PI8RdHASq91cqCyTZcU8732wuK3slCU9SMjH0P6Z5HTSDmzrXY4FXyWn/J6P9mug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vi8NiA/O";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DAB606A686
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DAB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi8NiA/O
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb5f0c5348so356885e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821013; x=1797425813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=vi8NiA/OesWO7oROB8XCrSviMDt1IJ3asZY/xZMhCXwQGkqO4JPR7FgvbCKvG5oIQ6
         MPUX3j+xvLZ1HVGDAqRvbUZ/WCUsI1hSuPKxdIKr1jAfWCFdwy554mxRwAYkP5VYo3U7
         6Zt3O9fxqm04ktGh4IcrIJxwBUOkMsFuz1CQ+yH5o3PX+PNNXcowsB5sPp+CU6gWkSa3
         SzNBCWm/OUkNxukgF3OmjQyJVESAbhx4TfuoUwu9kfsQOro3puHHCfw6OBtVHIZ5iRIA
         +qdDMupkLfHHsYcMinwsaoqkI0sPOtVD7FxNGI2jytHBtzC/1KYen3OWuHCCCwqnZSfJ
         MWvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821013; x=1797425813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=xlfyHOkJn+1AGVdAnN4nsopNm/8Gd6EDTFr9zmSOb87CKD2PusCHgwpszfoFFgiEs5
         cGTdFgdg0jbIPGeVe4gRXvy4j2X7WHGjdAOFeaTkolA1cg7PYJ/mAS+kXdWJtdfGNjme
         XmHoIVc7y6Xm+v6mPtgtPo7sXAUmT/11G6dCtVsJJk9qS8bC4E09aFd2U5d35EKF8Pz7
         eFbM0WvRi1hKChdcS7sbflrWAmInR0KX0aDkol2daw3QeFB2Jw6e1+OgotsL/paUvqXg
         OxbLDeg8H+5pB5ototUkDZZ28FKdd8sNWOHL1EBd7Upve/NvboEjfRG5Yn+hPxK8ifzy
         fo8A==
X-Gm-Message-State: APuU4Z8n+V+TaICF2yeCzZxm30rmr4DZS3jZPzjFZ8KF1u0BUmfiVYDt
	TbzuEwfx2q4WtnqJAI7ACvQv/jddkf8OX6inaxOuWZ/Vq4l0Vwc/1Wd9P2OIFeWxzC1aZg==
X-Gm-Gg: AZFdTZe0/TB1lmKVrpjo0Ue/QZ09SMZDxa90xpvqx5C6j6BnDidUvGwFct0wG3lk5r6
	XyeSPEc4psT6ysJYUw2LqB7HciW+Zq79mZJ/aZKm2lZDYgdk8/WtwjHb+OwxZCrbblR1UfZ45s5
	zPUgG3NWfOUDIUqXxCzPWD5rTu5TevgWAJwQJMYyR8I6g2yp9Y2uIDSXqp0M0ApEaoMKG0FMCsX
	fkz1Fgstw2c+lAV7CCyxchGtDQPwsldBon52hIqD+Kh1IwLu4I44jo1glF8nTo8jRLVEVvtDhsb
	Ot6E2DTPXmDLhEZjn8EVE3+Ekd4fsyShga4+eQ7mX9jlid1A/WmN+j63YcT9eiT5YL9GgLIMhVz
	Ln8HqDg6Mx+1CZjD7NjKJkOsDXE4Yowy8cx8vYW9e6V7b2bLcyZ4TyBlOx58qdTZH6OPKeCmyrx
	f7AHK+WLgCU3sojGP5YCFd3I/THGiqMNxhgWGdUgGrg647jeb4cjiVGSeYxLKtBg1ilmt2VGI9x
	QDjfeCc0vqANdKH2ir9Z8JRBgPcU6ZybrL8GlrhT2GnMqueLwuNRyCeZBHO4w8X7k2AJIol/SaU
	qgwElEE9RyCl6yt/IouwbHlnGygXnrZDaPf/PK3hjW3RvBX6Lo7y
X-Received: by 2002:a05:600d:82c1:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bc11ee141cmr24664845e9.1.1796821012556;
        Wed, 09 Dec 2026 04:56:52 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:52 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 09/14] emulator/btdev: Keep the advertising set after a timeout
Date: Wed,  9 Dec 2026 13:56:26 +0100
Message-ID: <20261209125631.602766-10-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125631.602766-1-rolandschober1968@gmail.com>
References: <20261209125631.602766-1-rolandschober1968@gmail.com>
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

When the duration of LE Set Extended Advertising Enable ends, the
emulator sends LE Advertising Set Terminated and frees the advertising
set. A controller only stops advertising: the set stays until the host
removes it, and periodic advertising on the set goes on.

Disable the set instead, as commit 558c44cda02c ("btdev: Fix removing
advertising set if it was terminated") did for a set which is
terminated by a connection.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 3987972ac..fc5cfb1ba 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5833,7 +5833,8 @@ static bool ext_adv_timeout(void *user_data)
 	adv->timeout_id = 0;
 	adv_set_terminate(adv->dev, BT_HCI_ERR_ADV_TIMEOUT, adv->handle,
 								0x0000, 0x00);
-	le_ext_adv_free(adv);
+	/* Only the advertising ends, the set stays */
+	ext_adv_disable(adv, NULL);
 
 	return false;
 }
-- 
2.47.3

