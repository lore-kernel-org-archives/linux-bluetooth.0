Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723557;
	b=oM/TpDFVxynQOemplZK4bSRL4m0s6DFHHQ5l4xZb6vNTrXeX+/6a990EBFiQzoEJwNE/
	 UfFfWvMKthaoo3z0rz0tSAXB4HbAmi6EcmIUgO5xklbRvrZKxrzgxcrU8IiYShV20agaT
	 Y1+JMbbq0Xbbj2Vcxe5+jtjnUdxN8f3kAATZGletp6hcxfYBVR0HDd9XD1rFAjSlWOOvQ
	 u2+DmL2u7WBe3uuaFaAg+8kpEJfXpXd7aVuW8NOTkPovohB+ekqYovOKgmEnko9dtXeXq
	 QNxKVzR6n+m0ObJkdFJaYbgTUfqYfuXfzXMwLldyQ/X7TPFj5MxgrSzh7SJuJFaclFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=46v/E/A9lLUdzCx4RbbrM69zSEYkQb8QNuAYodLm+m4=;
	b=Sa+nVr9+ZVIhHZbTzkxg5jHytUmMOdBP7J1f2QyWdcODCEzB0IqyX+eOCGk/r4ATShpu
	 qsBVSjExQCNXBm+uGA3oBRR0Oi89tS5HZ91odMUe+OLlLfawgNsUvgtx7jG5K5qqgVNI1
	 t0RENRQ/QuOoabqVXgsZM2qK6bBSuJlS6SA53ypqp7ncGbHjQQ6dOLWwiHz6uRzQEg/do
	 CDMx8w2rIPGpuDvUjPxWkVsei8SGejuSI6kJJTRtTitPZUTgMOVZUKK7FWLlzH0LTn5JI
	 KP+MeypscY7Nd0gKGm/kFm81QQz29ncwkk6Gm3e3634vms+1Maq0JYRht09+LVj/nkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tw+Y2lj3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2A1606A339
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 09:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2A1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tw+Y2lj3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso41749265e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 01:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723555; x=1797328355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=46v/E/A9lLUdzCx4RbbrM69zSEYkQb8QNuAYodLm+m4=;
        b=Tw+Y2lj3NEVzwtKyW1lYGRaJKw2f3nObAFWGS1H9MJRW7+zXYfprL1EcYpO2P7XHqe
         LIaZVVA1vvUWVvq5aDZF0J0vcsLdo7L6ab1xhDsyLgjQ0E02i1r5tJQL8DXBLispw5gN
         0lrfFoOxlzh9DU0pUwSkkxFxR622Jm+Hi985cgUF8VCLgDIlmsSV0rn1Y09pgJYsEr2g
         vp0TSRJLmGYWk0mxu3QCAvJGm/Cs13rwoQ4Z8Zqu+NgjldN2ekru2Yi6cqHmgz3XgvLC
         S2HMeMKJkMnTGaBNoIW0Ogn8++oVGFwZyLwkB4vCU8hxWkfHzFTZpc+Oj34F7TSO+7OY
         iNRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723555; x=1797328355;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=46v/E/A9lLUdzCx4RbbrM69zSEYkQb8QNuAYodLm+m4=;
        b=NV06laCoXSxbfCuolE9+mku1QmApZr5IWE2uHHLILMH4hIMptyO0Cjv1yOX9eDuN/0
         /jfpczu3vPri2JNCIbB6/+WiU0FTfUlvK8SzUGQtT7m95ui46IZLVazE6FRUgF3a+Ea9
         p0E4fV8DraJbLZrldWFmM6i1FDOYxpn0+iyUW9kDsKvOhI6oQsiK/o27u+QBZ7Z5NvtC
         Ss1g9WE8w827RVHsrWubMOIN1i63kQG/KtmWcoISzF1vG+zKVo0aGBhajSt8p88ag54t
         01yzoESvhCh6lk7ogZ49HOQY0h6w8HZBI/sH1JQUOYJW5sqdo49/GMuz8E0XbetAxvDw
         tBkQ==
X-Gm-Message-State: APuU4Z8sDt3PSlCm/25LD0TyeWAiv86SXJfPMLa7oAwmqmhw4cdTUmR4
	Fz6P/cd9WXxJOrtV4IFGXzHevOYZTgWINTOLfWipZNRRB174VcvsGQXJ
X-Gm-Gg: AZFdTZem+9kcvAE5w5iprGlJypOSQ6S3Unasgi5IyUJvceKr45xPemWsMNMAXw/Uqt7
	TDPfengkXAM/ZDQSOFzZgr5zuzZMFB3d+Bxkjpkik2030JwKbumzx1bFUK9yL2tDYFh1q+QSetD
	Cn9jXEZ/tLcRopcbM1sUVa9H9MD1jHqmupghj/Bss/YY8Tnu2c4IJmYKRwSH68DQKsROe+iPVrs
	0+7xzoPV7aCcBDFbDSi/OPwShhmsNbNzRg3TorBWH3FiAyE5T1Ab2lbRuvUwTbZ+TDqN791O1c1
	+FJMYrK8OXcP7Hp4sXEq1sr/aI9NRLUs8o1hTgItrs/yytJM7hU4BMfzFa+fXaOUbKqy+nc3L3A
	Q8ykZqvrUJp0u9ZVmF/JpmNmmqOBPOmQNt1HIA85/aB0vAZfOddPHNLuC4mwkx1GmygT7pnSA5m
	RPOnuyo4x0mXOwDmtU8HlC1jjDnlxnHcKfZl5X7EzjbRI4yu2wAAbD8dp1m4/DfkAASR5++1U9S
	4WjLJYZfIKGqmLMPvQl1FAWe3QDp3hxBdcODBX/cG8TXLxvoE+hTm0dwsDAc/edTjVE+7/UFPE/
	bW1LF+bezIrvDA06
X-Received: by 2002:a05:600c:8b5c:b0:4a1:7e77:c382 with SMTP id 5b1f17b1804b1-4bbeb8bd7c1mr254676905e9.5.1796723554943;
        Tue, 08 Dec 2026 01:52:34 -0800 (PST)
Received: from oslab.. ([23.81.37.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm37043015e9.3.2026.12.08.01.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:52:34 -0800 (PST)
From: Tuo Li <islituo@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	Tuo Li <islituo@gmail.com>
Subject: [PATCH] Bluetooth: hci_bcm: fix NULL pointer dereference in bcm_set_baudrate()
Date: Tue,  8 Dec 2026 17:52:19 +0800
Message-ID: <20261208095219.613050-1-islituo@gmail.com>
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

The bcm_set_baudrate() function dereferences bcm->dev to check the
no_uart_clock_set flag when the requested baud rate exceeds 3000000.

However, bcm->dev can be NULL when no matching BCM device information is
available, resulting in a NULL pointer dereference.

Check bcm->dev before accessing no_uart_clock_set to prevent the NULL
pointer dereference. When bcm->dev is NULL, retain the default behavior of
setting the UART clock.

Fixes: 02d056a3404e ("Bluetooth: hci_bcm: Add CYW4373A0 support")
Signed-off-by: Tuo Li <islituo@gmail.com>
---
 drivers/bluetooth/hci_bcm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bluetooth/hci_bcm.c b/drivers/bluetooth/hci_bcm.c
index 83091e5c5702..62e7d154619e 100644
--- a/drivers/bluetooth/hci_bcm.c
+++ b/drivers/bluetooth/hci_bcm.c
@@ -182,7 +182,7 @@ static int bcm_set_baudrate(struct hci_uart *hu, unsigned int speed)
 	struct sk_buff *skb;
 	struct bcm_update_uart_baud_rate param;
 
-	if (speed > 3000000 && !bcm->dev->no_uart_clock_set) {
+	if (speed > 3000000 && (!bcm->dev || !bcm->dev->no_uart_clock_set)) {
 		struct bcm_write_uart_clock_setting clock;
 
 		clock.type = BCM_UART_CLOCK_48MHZ;
-- 
2.43.0

