Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807105;
	b=PDHSTUEJUt7tw0vq4t1T1X0JQuC3u75ESNOLnNpCtdyo6cEKJXP8Fm2a+UZTnEo0MPzL
	 nYAc261ol3NSOmeDuB7I+/eCzOX08RujOEij5Ge1TjJsEcOLeOb2K+oPMWhF2mlCBx8rr
	 vFM0EZsg4DqhOwCcKC+n4+LEp65eQN3aHJQRct+j+0XSrU5LWrryNDdg2yP7ZiR43WbB9
	 Y57RUW5WbXFj1PQOfg8X81yo+ZE798imiQ+BNpSCxoFgKZSw4nz43wQK4IN8KPfSJzpgm
	 sLG3H+tV30Cpku9hX9VJpaa6Ccw/8P0Sduvd4TEZGkNZ/c5m2ujw34UcoBD+B0WlpbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
	b=zzMelVDZxbMDsBebJ9Z4467td5rX6OI62YpZg4RbxOQy2bVe8MUvZOyCV21zgnUJ3V+6
	 hqywuBNjjSlicaTbgkI6NCk8VzbtomVin6NIYBeivtLBnlXDcNaHfVtohr5Wq4PLUarFp
	 GFArmn+kqZ+ecpNBocMDUeq6//PRf+DMQgC/wI1Cy0+PIzXC5Imxstx1KEXKvYT5ZEu6K
	 kRjKxLLHtcOyCqqu/2fis7/KmhdDSToc6QokjAbemaMg4a70P47bJJbqmmRg3ZJZVFbi5
	 6C1hgOzMOHBt3qnO8V55Z0FAOTiJNv2hbOCy/s1E9gvt/pdfZ6M56PnddRZd9g+eZdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwSoe1KV;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DD6606A33A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66DD6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwSoe1KV
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a8eed31158so32784f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807104; x=1797411904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=BwSoe1KVld1ZqFEG3RANMlRBYZJ9w2HA4rNdY+dRT9M8plwXXRcrL+U0aoAihlka+g
         o96y5qbg4ZOg+zC5FIbvR1zeLKxjFKniXDfdF2KeqgyAbyVusMbu7aASe8H2cWi/BWSK
         fGu3zsd+AgIWPIlRH6JH4GD+t3N/z23biS/nvxQmPrTOX4xVW8Cj3xyqKD03zxkv3xap
         0s+ZEwyaz6jOZpWwrCc6coEDOcfgtRdoINLcqGmxoFpkkIrItxg+9h6vmGaoahAqqgya
         oW6uxEGtPKqJvkpgU/tkACXgRGAff1kNFeKbWsEfdIc1bFHOBc/XTQzp3Glnk13YDdtT
         AudA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807104; x=1797411904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=f22IYOYLTKDSOh6GudKQm31fWb440KhhdUA1rcWC8GhSxvq8BT9fax0sDQBuff+8gt
         uNFVozxEeJdIwPiFHRaR7ZAHrpq8tYCi6Ey/M95/fuXgDEvA+ioGh9DJ6aqjKLmUs+Th
         XBk30a7FqicfNGhXPDVfg12dFp8tT0gw4+JOq8vw+2a1nCcLa4WggHJk15Y7oIE+HyjF
         HjpteXPkCxz8PRsvxohRHW6M3/OWdXDQ+0268k4fdjTmY6SIlyHyFDujJCWME1mtgSLz
         OzcWGzibWWZInTCMFRckz5yKs0eZQKT9wxKR8m1QKAhBPmquKoTgPxB208TBqKXSYTa5
         45Vg==
X-Gm-Message-State: AB4q+uHOscbx43XbLfQSiXdmMX/qiOAdaaMW/wDQOsw69qS+j5reNl+h
	NOGOnl//VGdwLgiwovf0PwAFxEh+pmkqNSnkbMWHGajdWRD8BcZn2Ms1/v4Y70ieVcU=
X-Gm-Gg: AZFdTZcSmY2rDETUg+ZYJy0ZXPXQfgnJoesihO9yfGA/kaYWYylfYl9LZFxpcfNXOy3
	oxb57AIjdJmtzIQFefWkOIbMa5XdX1oSCUcuflKRi2x3aYX8z7236HPG9iGDYIbbheOclzjHX9m
	k+7n6vfSOfvP3IimHOfN82jg/179rg8V849BbQAAQP6t4txmSARBsmLolimh8+T+I1Ttpt6spv0
	hfYgE7wvQ+fMDVlu3cyqlp5nmyBkSaUeNhrwUfOqDmD7XjPqp1B8BCnsk7m9DWJ3pMN6jc9TFHy
	sTEEt712/Vk6pEs6xdjdgHIJpbuKu17whMbz15uJ+IItjO1tKiyglJajC1ElaokPWT3hge8plGh
	yiQFovvTUiKYdPt4twjhYf0L6+pBrrJ/BRjxf+E0o/EfRZEZlFe1Z8RrGeFwuuZtIF18Xqn523V
	2IAh8xUi+u5/0t43JrAjPQ7eDsRtxNCUFBUtFCT92SFJ/whMBup2drZ5Tbo1MHpBvx9EJvq0YYn
	GKxmwZQzl5CRBcjPeOlEBs7Nhi0ptlBDRl+c2UgK9W2Dka39+SwoJkppOedCz4MvL94IOxVoz14
	twVy33e++nXIkUos3jtuoMMiUfA7cN4+zhA=
X-Received: by 2002:a05:6000:2381:b0:4a5:d259:4c57 with SMTP id ffacd0b85a97d-4e0f4a37a25mr1329745f8f.2.1796807103643;
        Wed, 09 Dec 2026 01:05:03 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:03 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 05/14] client/mgmt: Refuse negative values in byte arrays
Date: Wed,  9 Dec 2026 10:04:40 +0100
Message-ID: <20261209090449.175073-6-rolandschober1968@gmail.com>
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

