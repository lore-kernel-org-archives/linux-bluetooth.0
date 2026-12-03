Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336163;
	b=c6Hx+CG2b02yQt6KnJwvsaaFCRDpxlGkYR831GWEG2M1H4sVdoUE/Xnmr5/jMBB6tzKp
	 KxsCd9n29HK/dySOi1M2INNWiKi0ae331OyvUS6TVmBfahNiRjgZKh8WYaJpjRfptDMfj
	 4dbg33lE0FKQxSj3x+soRvs472eBE4HqVW3YxqYyptaC4D/JxA+GfGqNG+wHHQUSmMjv/
	 Wp22bgQCwvE8XR2F7aJxRshZq9DRZHEfevSDVv7FCEn2raV4aib8+lfnSETJK9XV9q/1g
	 21mC7I1Qv+kClI3hKY4TXTVHSSLrxUMY0oC4l0DYnG5OxoFzEZdOZnuZl42KmmcBQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
	b=0kMhIzvyBHgwZibVnlP0Tf/VT+PU+2H77dCHkgFwo9+ygsrizAe0iwGc2Q4dYLFayw8y
	 +XMdjuDfXrPgzKdRtYrkyIjchZSFoP1qNQ0xxJGJKVutn/7Afvnx6bN/4HwSaG9Ag0Ohj
	 O90vgM7TnmQZ5r4emXXC9qsKEvHgbHBSQdIKfHI1FpDfVs6Y1d/YBm8V6ScY5B+pIAeDy
	 T4x9xZLgZ89VyV3mJZu9NBO+12tTB/8YoVvfunjf2jSR6sWzhOxIMepI/hVLG5qUEmhki
	 gKzyJQOy2Va7eEm/oDh3KiJMvJCrOkej7WguXfzt0U2en/kFRXntNJto7wRtnbe3ABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXyyDRmO;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B374606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B374606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXyyDRmO
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so269335e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336162; x=1796940962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=zXyyDRmOL/fNFh9WmgAyNQMtMaSuVTwrOm5vpQd8RvfeiRK66ekPZW3smiywExWKGM
         IKbl6EtiW4HUue9Mh+xzVdCvLa49a/mZF0GdFHyrVO4cPR619J1JPG5vGWiG+ngcFXO3
         qvcnT22q3En4Vyqj1geOXfpZ8lZki7CpQLctH29NIrkYkNH3jB/nznv+w+TZfjKRVqMf
         TjTyIgzvyv8putF6SzYdKqdlYSOJxU2xFFI0dwRqTgvT3v+XvR6TKF1jqn7t3a8Xhz51
         Ov9phRHjXKmEEmsFbHdqH1qe9KKs1VzhGVUUcM/8wqWcv8yJjzlC02FJg3sjgftmkYJw
         TEfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336162; x=1796940962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kPGKUK0zgzVR5/xIgUkMlwCyhjys4QukaYhgJep1IB8=;
        b=ozBYbnAgM+gJ82cPmW3msOQilj6BK3AMd9iq1hpvdK4i+ArUg7U+mLw4HalEDZN2hl
         EE+jfX0G12F76d34EYAYWjKjHnEwCOWHXgs4eGp6f5sGXn4JxXcwdYxMymATl7WLLz25
         cToU4uRE81aEBEJQrVNlriT1LymGkbjgD3NbqPLJRCh/28vxX4S+Uuk7/ev3T2IAKKfk
         IVPAxmIUgDHOsPPhP2huYLnnOHfg4JFJLQWl2J1d68jxtCp0BXjDlRzwdTE8fp+oNgrw
         z+EhwBIcnlrVuQdBEbvyQCv8jB+4REvT2tg2gGVCpoYGnTruJAtX6C4TES+dUUIQZYZe
         5Q+A==
X-Gm-Message-State: APuU4Z80QCnbEWK1DZdlprF7cRgZV2ZNQTsephqhCy9s5rluEapNXw/X
	cSc5UW0G0s9QbckrokTv0JKGFdfOfYq4C4QDdXwQwYUsyaiOJtNsBnjSsRzShmuX
X-Gm-Gg: AZFdTZeLld6xnsyASGTXShDaM0H81hA9pegMMV1mEZGWGlewbfo+z9aG6mMkxiaTkue
	V4vq6CHTvB7ccP3455DNPIwoubmf2zv6xl5C/GcVBuu1qQd/MVDsDQI/zFMcHD5Zrgf77jIajkY
	90w8zgbad5KrWNrjtUaqaSH0+mYjxHkYgnXPWd97Xajt8djAeTgEF/7W4My1sWDuOnx7ZntrjJ+
	ZuwgnSvMNc819aWsyApkvGajSmyWC1vi/HQHiIUOPRCeKKBgryo7R7a3dr34XFduQ7Uy7DUEAmM
	MdW6rfRuR63IyjWgl2y6m16tCKUD458MThRMtWXEKO8V0bxZKojljUAUZ67tBzIzD+YVgjc16vH
	LrR8cf8FOn7xFm1OXnlvs7BjQdRDJBoNp8Rjhn4/dWqEjkQJ5JZE0GJoOlpfcNNefIGPHJCGq3o
	f+4lKL6lHo3f1/mSNwOQUTKqCA2g6v1X5SUHcvafVeVFh9wjYtzWy1sAbq/udyvEytPt4EAjss4
	CRKOWCXv+rS/zBCREhL+x5W1ADn1kWZCO2YvUW2JIFtGwD2TgHmINOfxVSmq8mchKvhghgt/Dun
	CxnEGoGjctY2xDSXX0Ww4t7yRaoaqkFF112lPcT6TKBor8mTfx0TrYdI+uoDnWGbJkTDuA==
X-Received: by 2002:a05:6000:2484:b0:490:6e0f:a01d with SMTP id ffacd0b85a97d-4d1e263d131mr360811f8f.1.1796336161588;
        Thu, 03 Dec 2026 14:16:01 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm1584273f8f.51.2026.12.03.14.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:16:01 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v3 09/12] emulator/btdev: Keep the advertising set after a timeout
Date: Thu,  3 Dec 2026 23:15:29 +0100
Message-ID: <20261203221532.682750-10-rolandschober1968@gmail.com>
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

