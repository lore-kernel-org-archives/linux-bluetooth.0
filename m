Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889500;
	b=yWlWN6eCZY9NJnUr2TCnfshlexUAdQJlfTYip/MDlXRrZbYMxpazh5gk72QxSh57gKax
	 Q0eXjUuySnlEQwnDmmkYZTpJZ57Sh7r3JroUfYBeRJwzPAXv3I8j9NteCmAYq4mvPzRGb
	 pcp8mYw16Mi5SorV1LGWg3I9f1h7G60gauwOgcEgWz9ZEK/o8HYEyho8MbwO/oLPXx9e9
	 MUM5JMC3VwsnCqoCgDd8r0MizPazJIf9nHbe5v/FtoAF6+cw2kugeYtovbP6rv7Kz7E3K
	 GZSjcVHpPlX/G2toYPlGKciweCRDyj4+Whn/Ka6V1FtZ+45j1W/A+6bp6lA+Wwn5nzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=QWd9gTTzsHAeXuXAcUXWuITRMguEWV07wRf4f0ZLn2c=;
	b=aYwcJiC5gHUK0ddAl905NvDMdeBVu5HLpeZQBK2YGwXggnPzEYZ3BqEiFtfdk19paVgl
	 c24eyZxs+L83DMGhcj7mYsg/whyNoSnbK1amPk5GcLf3qiGwxN7IaF/DW20OG+X/VBCIk
	 zpVkJpaYDPSIj24mNL8s6GsfxLA9K5oY7W+yy7GeWIFx90pT+ts6sm+2mcmv9BbtlS9qF
	 kOj00aAklXopvkMElT0IGipiEYeTGkAepMAcKSWApcORpm1VjhnKxWraeMGM44NAfOd/P
	 RphZRkGjsN9cx+/LZSAop7Jkd73aRFchF5bi3We7fLqkV9/e6hSbR4PdlW1FC5V1xlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A237HjjK;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD12606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 07:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A237HjjK
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdece95eca4so837108a12.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 23:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889500; x=1797494300; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QWd9gTTzsHAeXuXAcUXWuITRMguEWV07wRf4f0ZLn2c=;
        b=A237HjjKYsHi58Em3HeTmewkvRIQwFPuq4EE3kfD53Gf9TLXnRxAhOH6gPESnVW1f+
         vTB3xCFbQe71Sm5telzWW1FYXrqulO3UjcWvRXafOwFHdl2NpevDmdJoCfjfrKLVVTtg
         ACwY0P98KFrCXaoG9vMynnyfvCi8M+he1scbIpx8h02yfrP+Jrp/J8Pwo9RUSvORYs7Z
         KXQFu+OrWG1FgShqQ/0YnYVkJkUJugCCkl0oQbHl+Dv+I/Sc1jeZwNW5n9aeQxjzzI+I
         rLmyLBe4uWfXZLLE58wchYcmRykRjsA8P/ZFewyPCK87jkUyMh5QGRlRNRQBhL6ouaru
         eOdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889500; x=1797494300;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QWd9gTTzsHAeXuXAcUXWuITRMguEWV07wRf4f0ZLn2c=;
        b=YOIQjO7O6Ze8Leg2g/2nZO5GDhS8HXPndQnw2c+9vyfU5tLFd3wNNqndBujYGjKJW3
         uAa4P7Z789Mop7M492jw997ZKjzUiIMvTgUcWr3xWnI7aeotoCwv/LU1M035/oDi7Tom
         GKstpErY31pvTg0eAeiIedVeHryP127NxzuumsxYvksFtcnRCFjW7Swh+D+3j9oZlZkI
         ZKxMq0rIY06PNEmY6H++5qFYCuPFNm2QHYF9/zQEjSGfxbt09yRQ3Dlp1VzCfwh/2Coh
         UzHXOatalNcUgAx6EtHwnSk1/vAyjiw8skMeW5F2fY6+rCj6xpYsXjl1tBVJ4wa4lZ/i
         2zJA==
X-Gm-Message-State: AB4q+uFWsla5loqF4Vkgvjg5+ApwgLQVw9kq2i4Nr/PC2o6h4Mfxf7ln
	em5ENjGGGG05Bc/AhACv+GP2E1ldvUtlxzq93Y1dMzqF6mnYH06eR4mGPFl04g==
X-Gm-Gg: AZFdTZecB8wU9RtrVoCylUx4cCJbow47Yrh1ZiQ6znOwLrk/KWuwjcVnfGR+X66BhhM
	HOIDweljH1zaLlzTuXoxC51PzULbGQ0Tg87p9GFOhoItUPDMU0Gp0tn+97BQVh4DCJ2oSDPtJKQ
	LaOiXdQo69jxJC7PgH+mi9IgeldcR2Zic/+cgz0kFfnjuLCG4LX1+zTDVrElhyCJHfHfAVUPA0C
	RPqBMxFe+tqJ5BoVMQIf2h6rqRM6Dog+Gce3nRyXBAL6+bmwPw324VnAqjcTA406PSW1jAV2CZI
	W2cQfiAF+KbJsstOI7STlAKHd8OR968AsHYdZW3D/EmXTk4xHDbc/ALW7F3BetTZc7EFDSJSLSL
	osG25Bt8rdvGlHU+WVCGPvYsOeTXj/wHF5sFuA44OtqtbS2Bk/u1kh9TukOoz7cP0p8jttHDtpG
	vth+UQZI1vqQHaioOEa4XJHhG5GAcLEEGiTHJcj15dMBkFdMEfc9RxUDb5ouqgIevUDMqERr5/E
	4qNdvpcduTa9mULQu7BWc3EbSCt24RfRxqM/Mw0Hp3q74Cpq8UlIBmW2OOGSWoz
X-Received: by 2002:a17:90b:184f:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b86f6dc7afmr4357134a91.43.1796889499698;
        Wed, 09 Dec 2026 23:58:19 -0800 (PST)
Received: from [172.17.0.2] ([20.109.162.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0528746sm2173713a91.4.2026.12.09.23.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:58:19 -0800 (PST)
Message-ID: <6b1a5b9b.59d373f3.168d8a.11a4@mx.google.com>
Date: Wed, 09 Dec 2026 23:58:19 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6221939251500143218=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Channel Sounding and RAP fixes
In-Reply-To: <20261124153856.216054-2-luiz.dentz@gmail.com>
References: <20261124153856.216054-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6221939251500143218==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       Channel Sounding and RAP fixes
   Pull Request: https://github.com/bluez/bluez/pull/2910
   Created:      2026-11-24 19:55:11+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============6221939251500143218==--
