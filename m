Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818659;
	b=o9tQq+gt2NE0rxR/1+SIwygJ45RNAFcZUzIlnrkX1S86R9BGN+PNNrUPdlylOgai0Cqc
	 lyO6jvunS3nKu3Ru3/NqtTwbHUohj5f0JuUhAS9BNsPHqOfz3eVNPn22VjXdK3muCcqmO
	 z6RbGX7VUFoeVZ1/JCqOv1xrzngfPxboUdyvLceSxS5D1YzxhIuvTqwT9IjOWgo52Lv3Y
	 bsQrEzDqTVMu3LYUxmMJeHSaeTrMuoChqvn308V5+zkS5Ma27icToJOFmaPJk4I0pSFqR
	 8QwRTQ8v++R6kZcItHiihb9Q9Mu+k8B5TQ0QKK1rnA1qHu0DXjrA+RptfoSq7+02MgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=GTQYdzWrxyTk+gbBfiwdS/nebqC+7OXH1ryhoLH1x6k=;
	b=jGqO4FDSzumDcDzjVXBWQa2oL4mG4v+2hiT4IQMVZnM7Uwb8KsZTtGvk3qrX2N8lOwDn
	 Sr/VR8+Vvp/6MKHMx9uv1trWHTSGhVuWQauBvr2hRn3C/6KmQ3zOp8xXoBTmxQgOEngaO
	 vBGu6j5spEFr4rdo3b1/p7juQBnXICRxZLCVr9LZLyHWyTppwRtzjVAxooH1CiAxsWVmc
	 rCRU+r9Jfp/NQ+MoWEaiAd8T3Tn2yQAr7kA0Sc/LId/54KwK6eTbdv7Mo9DzEoMzUP0LO
	 A8591dhHL7fhmz7kxViriTxLekZ94d7p/Das2JkRkmxfS4Bewq3mfEaGmI4sEBKRqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NGd/Suro";
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F91C606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 15:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F91C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGd/Suro
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so3642271a12.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 07:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798818658; x=1799423458; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GTQYdzWrxyTk+gbBfiwdS/nebqC+7OXH1ryhoLH1x6k=;
        b=NGd/SuroQGrsq+5h4IFWvPXfC0VLAxl/CUdUJRllx5Cvh7uXehLvuo39kyi72HBoZg
         b+YTDjyFITUJtcwoneHZGaq8uRuQZicYojsAn9PeJqS3mrN6Y0akoUcckiXpb8PLeiA2
         DfN4/eesKbRdyBKtp6RULHBzO9imvkhdYASw5fx/07RzAL0xqIP/D9bi8xU4PYMn7uRk
         dNcUkVSZGDPNI0Fqzk32crOdnw41iTHhhCDGb89TqEDZD0SN95yCmAPmTZXK+qvcn/rn
         wxvI6UGt7eEwFqs6HfKlaAiW8pqHu5F8myeC9ESzEpUdFpWrGNk9P57Fw1FtwsM9BjNg
         tYSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818658; x=1799423458;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GTQYdzWrxyTk+gbBfiwdS/nebqC+7OXH1ryhoLH1x6k=;
        b=AvFURmSbX0VgxtVtZIu5WbhIFB3BpjUkJPjP8H0QGLUDf4PZZaRV3aRPNZJCUGho0y
         9l95E9IM3WIlh4OSiHg2l+rZUcV0xCNI+WXlct0ejaWVML9zVIZo1ZEpErUE6fCOR0Iw
         IsLGPAaBZxxEppmhSfuYl6PxexBR1EazlJgrfffL8VqvBLjFjPzOHa0yrGG//zsKlIfW
         TCDOkmP2Qr96oKQQD4ItTWHmrQfarY5pLnMo/VOrGHX7kyWyoMXc/oelw8K+LaGwC9+2
         mJ9vtAnqLB4YGGxlC1T/GBBOnTxnyctVP4YKMyP+Hay8CUFzWVyaL5nJJogc3dhH/wCd
         cFiA==
X-Gm-Message-State: AB4q+uE20VElYtaL507i5XRHgybtcRZGXsAaHKi5Gny20dY9yB3spH9l
	sp3j/jzrRAsUt5id18D9/TTTyu0ZAW/Lu0RzFd7Qk4WJIQcHcDVW0UdO5PtxWQ==
X-Gm-Gg: AZFdTZep9KPlhGlJXBlJYSRpVZUT0dh7nPg+qD1tCCBzEq0XfOEMcqZTpj0nMj9950u
	wSu98+ky+qBUED8jjgbW2LT90oIMD44ujfZWoQKGwa68DfF1if8iY6vqrW2PZI9IQyoBfycYfzN
	zxMk01P+y+lVK77vOdaaO/+RKZYgzLh2IIzPw3dWRqAXHrXidvLZUWPFYTcvQLWGTC9qFYenKBr
	up5GcWo3oAAcURj5Ac50ZobOjqm0DGw0nT6/1h6nieJ1ufHqwWHIElPxDdIbuDVqg/c1s63pPr6
	ExoQQRCQd906Iq9dlKQKhCLlb7wzkPdk7I52SimQ4maRFw5CaUqFVvgJiCi1xM18BKawOVRX7oH
	OP2nqK6RGZD6PKitaFTBlk6056Z0b8NwnEnu2fd94AnwBKcSwYzNfDusf9ZFyjduTjSxQ5LxtKB
	Ij14hKGg9jNObpAAGjbKJQxeTyzMS/wTtA/gGjXjOCyvE8VJVdRY19N/xWcXMpMLXQcV6jU6w5k
	V1TP0A/I+fE+2d9EaJtEEGR9zheYsPEY97koKEsBWveeOzm9rIz/MydvJjf6ZrCN8WZX6o0U+Ug
	DXFh0Pq6j8SjBn1MJpJ7kGXfESMT
X-Received: by 2002:a17:90b:3ecd:b0:3bb:82b8:4225 with SMTP id 98e67ed59e1d1-3bbbb7e09f2mr24079666a91.50.1798818658482;
        Fri, 01 Jan 2027 07:50:58 -0800 (PST)
Received: from [172.17.0.2] ([4.154.246.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm66593106a91.9.2027.01.01.07.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:50:58 -0800 (PST)
Message-ID: <6b37cb62.812624c5.24f143.3413@mx.google.com>
Date: Fri, 01 Jan 2027 07:50:58 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8504210403746078790=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, arsenova@a7snv.com
Subject: RE: [6.1.y,v3,1/3] Bluetooth: hci_qca: Do not write to the serial port after it is closed
In-Reply-To: <20270101130909.3415159-2-arsenova@a7snv.com>
References: <20270101130909.3415159-2-arsenova@a7snv.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8504210403746078790==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/bluetooth/hci_qca.c:2081
error: drivers/bluetooth/hci_qca.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============8504210403746078790==--
