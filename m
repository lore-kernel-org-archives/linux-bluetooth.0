Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632473;
	b=KBmWrLRFwSgnrB2IImpgvlmQGbBHjTNefp+4RCrJ4QoKYMVmlRIuCQuuGmFHJOt3G5ws
	 k2jAZgMOg1Fl4sRK8rHBHrmfnBK0jl+XsfOwCeVJiHbtpShdtJ9OSFlyijjNCelini9sJ
	 eSzvMhUbS8v/EulMRdJ+HXDcowss6eHFnnyiiIADlcJnDHnJo8Yh35sMnklxjnJWVEimp
	 opmp5B+CfL8ep/2WvqoxpAWgVI/ekBVksxRovvcBHU8lrhE1zHqgGoKx69lB9EdLDJcrn
	 ecxmug3mt7UiH5tpAcLWsO6B5pwFyTunShtheluxGeTVS3Z43Hh/dhILOS7i9nACzeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JC5sTRVIjIKPDmGnH8T5xGFYjKGhLYjnPrbJTyMdjLg=;
	b=SScoiyVFeim2l2QlCflOWZw/+1pwEfnAWtpYI9/oFxOgaJKSmNs1ftsnyoj9MLt75bYb
	 8MvtdYg2ErcGh2dTyx2q2LAUhbOO6SCF50tvAZZ0XxlFEnh1UKsyiOIo3JxkMHk50nmTa
	 nUFegDipAATVr7ATJ5o0Lj9i4KZQoGVegYtk3isGNaw0fOMhhon/DRAMCJR3nJyt+Kq3o
	 rSPDp3byK/4cRHZWcJf50f4qp6aiP5mZpX4+f5Nrw2AMzH+6m/zKy9ve5Sl5Fs9RZeBVA
	 wdchqmK+WOEHABqj6Gv0rrn+znEwFtxaqgbdtY8rOu2KrRNp9whw81Kk0pd08rNsGSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqfNm2NQ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5E8606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqfNm2NQ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef43da58a2so641585f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632471; x=1799237271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JC5sTRVIjIKPDmGnH8T5xGFYjKGhLYjnPrbJTyMdjLg=;
        b=OqfNm2NQJzu0/00/VLoZpy/Vn0vnXhCFVbRqEVR9XhFWt6xfexSdN8uJN7miAu5dB6
         JdbGCnXbVEA7kZJSs57E2GvzYIdSD7W4dodIfDjiUYScMx8ngNh31DNfBZcxa8dh12F6
         VF53Kx9w+FQlgd1spnnfmwm16c3qKdT58IjJsXvgsL7Mr0MFulocIJ5/PcfhTO0hLsUY
         qnDF706pYCxJRvYhnR9WRTZPh+aAFDGovx2DUQNUsRtIvXt0EwJMwvR3EvP5EB43MUkb
         EJygWF4P3RZptyy+xp87saOUddphJzqVdXwHcCy0h4z2xvzKd1D5pCq8gf5nX9vvocc6
         YM9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632471; x=1799237271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JC5sTRVIjIKPDmGnH8T5xGFYjKGhLYjnPrbJTyMdjLg=;
        b=0/tX+OMgHmgn8hGCopapQ+qo2y6Xws/NTFMqrbu5r1N+t7XfuerkE55TiS1diM8agy
         M7kF3v/oNUwIIB1WPuL220CI5YCKj6U52B5JAHdlJdVnSVwoxWS/fxvcMTG+0m40yWmP
         ZfYCGLY0WKrplSLHIY6lNh+vcfD7dVAWD/bE7IpZ202F67b3xCMs2ljeOnM3dxQEbfgI
         nEJjLDfAICEp/HxyMOpokwf3tyhJxoezDYkAdPkuOo5njhnmucjw7/q9g4EgN4FmdY8g
         yfq5LJ/lpq50bjZXSGIJ7ltyAgNpUz2z8S2UQPBV4iqdRs+SRdMHV/P8QDN6F1vtNWwP
         TfzA==
X-Gm-Message-State: AB4q+uHNfRvz8Glzfjbz0ZJ092ty7gZEekOlEfnr9eqqVPzTNnNVoldL
	HtHViAx6dOuy2hEZ1f5v/w1D4NlB4qFbgSHTbcQZ3TQNaqiCrlohBO2ubsCrSQ==
X-Gm-Gg: AZFdTZe4u+PWcKZiAoxgdM97ngBtukRG+MW2tpBElYO3oZRLllgN1EbGHk+/8AqDqaP
	VLM0tMsZejZ8h+diLmOnjOn+PVSad1h6YgcV3xFCKeL4/qZYxAQ4j7+7iZrVD8Hc2suviMuLWOn
	L338Tqbo9aWKynnLHJc16lN3DnWaGKLOb//w68esPeOOp7E+hvyDTXiQ+Ryw0MlxT/3ZLU0y3sa
	+VV87yGMfd/8rMlxiXpluYyecxByEzlzkQ9KuXEkMGR1XJS+zI1KuAV0iqVUW6opDc1afv+0QMD
	STAJWspm6ZuAPBIptcNX8jag/Vj2WsGczEHZFpZ1wCkWFrOWiToGMxC3GREM0Ge4D3LF+qDA36M
	m4uWmn9FhzODHZuVxwSbmFULlchJdrEt4bbqhcjamcncr/p4bY8Z1irYovEatk7VQPLhPuLlzL+
	7NvVkM9RWIZmHJyEXbWoxT493w+SFK6+IYmABTWXnRzWTbMF1h86m+SzkuxM6OhbkNqcd76deSW
	PBCPJ/huIuziFSwWBwXe8kHjTf+hHOzvOPWl8KJ4lIT5OrKcvDrfnTkHc9F6pXoAF7fOi06vT1W
	LIJvAgt0EM94Ir7+NckiBRGu81KJlak9sG0RM3hby7GBNhU1ZZs8e6FyTKY1KCimWK1gfEYkzQc
	=
X-Received: by 2002:a05:6000:260f:b0:4f1:344e:92a0 with SMTP id ffacd0b85a97d-4f1344e9417mr44696595f8f.5.1798632471066;
        Wed, 30 Dec 2026 04:07:51 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:50 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 03/10] emulator/btdev: Keep the advertising set after a timeout
Date: Wed, 30 Dec 2026 13:07:30 +0100
Message-ID: <20261230120737.1566024-4-rolandschober1968@gmail.com>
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
index a19df7d1c..e2f848954 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5866,7 +5866,8 @@ static bool ext_adv_timeout(void *user_data)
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

