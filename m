Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336160;
	b=aqe4jLTBWejuQM0znvFpIPbqHGEwWSmq5oE87l+uwicZcFkPxsMSfEEHbhWyf0qSAGft
	 oZi3Tb1t/1I3AyoGHHgWkm+mXPUxgJHl+N3TfDQqLyMW964DRCV77wGzDGydFEZtX+ep5
	 fvZtyfA5v0vyqGIKCbFYgiKZEKAhyOJOv1BuS1KdqJlTap4I5uhIHYI5QskgwBsAVqwci
	 laKVB0RfMohfekK5LB1/77qaBgPM+lQfohESwWG/SVpNk1bM8+EZ6NfgDlekP6rL8UccN
	 38BJ7+qE03hYV6P2FORCPa8iMagf/dm+AiICaz0zGbI3aKBHm8cOogNI1654xC6YMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
	b=tH34Xxo2b5/dJoKmERPKWfgn/Q4xLyD1ASrS66hygTL6mXoyPgfU7eXy7inRh3G1yMoZ
	 QgU0eslPtTAcClBPu9DEN5ckj/Z6OnSiBG4Ka7RK1xeYlDUPwoKZ1lEZfoL3FG8RUqa7Q
	 Jwn2Qd7Op8RCQtT9aXyC28MNA1Rk0fej4VkWbM5HOmQi0ZO5JeXuCaLz19UWs/aK8BqKx
	 y/PyG5/FFk2XziU9s5+6spy2ia7fkgedsO9Ox0mMZRDbKl/mrS/tz+wZZyzesSyFw0MJS
	 FQCy82dlkYAsFBEYJQJFizYcGFiv5+oX/N4W5AYsAUY90ws2E6W4XdfNd6AvWFd9jlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVZspGsS;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B728606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B728606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVZspGsS
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so269295e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336159; x=1796940959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=EVZspGsSVjKedkZr+jkA9e8iITC9s65p9VOSqpNdL0+tSvJvb6E7dK4sUtnzHLloFC
         9JGNuQ2JEXLEQ7ufmyiU9ut/4DuGGq3m+p6VOU7VlO7T/0ZEN+JegCVtTOt6PHdXMieh
         QCTgN9E2PN91UeytcnIHl4ZdTR7u9DvqXuAu/RXWDVGL0FlXLaeOApSUHvVwEXTptk7L
         yTwanrVErOLfWNsUDmkI1F2Gw2UE3+Sja/I7jIlqp7Rp2qcbtW0hz7t90ms5U0W6r2EN
         3CL37Or1zsHT4JEftAyzSM6jpe2wUsnTCcUyWJxHlFWpL3wOSPCR8K84Dj79lZGvRsSS
         AF2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336159; x=1796940959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=AQNxBNdFNQhkvSRTSygknlHfSnsBs3w/8tfK56hACLIZqcl1kTY1OE72JjtFJ1xxnZ
         xPAYU1JsBKQmFbh+eFfvuln9TLtqAviwsCOW3i2PJtcUxSn7tFwiGVYA4Bu2U8Vd9qVK
         FH5NL4zmtJiW+8A4Ko/ZFF5HITfSvaQu+juH3OitvgIAxMHWVNoai1bxm1zQXNN/ViQC
         Gxzi9tkftThZdCifDolUMsOmH3KsG695UdPikJCoZaCLIuQNJ17kE+IPHaJR363XMs4Z
         SRctZxtGTVIMUKBDW+xpzkfIzLG6vGdkVnIU0PkcrHF7O8OgkOovPHkEGvBAD8FGWsv9
         jBDg==
X-Gm-Message-State: APuU4Z/sRciMkrEKfZSZ3itYZ1CFmz6YrV3ua8JHWkAMSqdfDia8iuG0
	rgsjFICkB+XbNNddLv5gz7rpPR3BxkPZLkVf7Zbz1q3HLVfxFwTjWXUNNKckCF57
X-Gm-Gg: AZFdTZeyx/ATqQTxoIMonBbOgiv51tpqkENef6A5T2kET9rz0TFO7w6ywikZN05/P93
	7b5ZL53IImhpwj+Nluwf9G6AamIqJiIqJvkNZrPQjsbdsD1T3nPluXQQ8sIEpLkuUt7UTMngTSk
	V6bEi0UBet7HYCcwIyOHsIXa/CTtZSXwQ9aJvS+owWx22fQLKmHfOhhaBhPJ+XSPCmY93YX6ine
	6pF8Sy4Gc+Vzz6Wt+cMj/SARW2UAowL/lq/2cBqjAAe/H8hpExuyx9c3TSCz5D7b6ub83SOCa6o
	xmd3n2xInTuGeFnyg4ui68fPtKP2OXqgJuAQH7Td270RU6sc43z8OXZnPn5nObZzyEFx8BvCFdP
	ubIvnP871We41dDTkE28LFtkR7xkqMLi28fhnZzoCY7OMrBpg7qQA0ypr9uadqVOmLKPoRslXGC
	i9iAxG5jMIgjp5ckDa8SiJgBFeQNe6xL0fL5NmJpWu0lQRQ1PthjoTvE0R7PCsRjDUsxp3Axm7w
	d3r3icPX6xDpL3ckk6Wun3+kMqUiPkdYoRjtyttT/9Err5p4wD5FRlHJ3pqMAvgA/BWkc7GrtlB
	6QCPmtsnD66G7AnhL7nDcSDcjd7umjBdgtWTX1UcJpwZkuGrGqDkPGLcRDsp3YG2tYqRhw==
X-Received: by 2002:a5d:5f91:0:b0:4ab:cb33:9b87 with SMTP id ffacd0b85a97d-4d1ed1bad6fmr354104f8f.5.1796336158903;
        Thu, 03 Dec 2026 14:15:58 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm1584273f8f.51.2026.12.03.14.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:15:58 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v3 05/12] client/mgmt: Refuse negative values in byte arrays
Date: Thu,  3 Dec 2026 23:15:25 +0100
Message-ID: <20261203221532.682750-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203221532.682750-1-rolandschober1968@gmail.com>
References: <20261203221532.682750-1-rolandschober1968@gmail.com>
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

str2bytearray() checks the upper limit of an octet only, so a negative
value is stored as its low eight bits: hci-cmd sends 0xff for -1 and
0x00 for -256, without an error.

Refuse values below 0 like those above 255.

Fixes: 95e89cd2e4f8 ("client/mgmt: Add hci-cmd command")
Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/client/mgmt.c b/client/mgmt.c
index bdf1bbfec..fa5abec9e 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2413,7 +2413,8 @@ static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 		}
 
 		v = strtol(entry, &endptr, 0);
-		if (!endptr || *endptr != '\0' || v > UINT8_MAX) {
+		if (!endptr || *endptr != '\0' || v < 0 ||
+							v > UINT8_MAX) {
 			bt_shell_printf("Invalid value at index %ld\n", i);
 			return NULL;
 		}
-- 
2.47.3

