Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951805;
	b=YJinRaEWGor6bXHUR37GCCR5V3uIiXPYfPyDfrH+ibnW/46mMjCbTHdONDayk/xoGyP4
	 nZwjwerVcif7xNenmNMBK2ohYi2wvrUyf9ZzyBVdPKLhyb0LjzlSOyNbifUI/g3QKPTek
	 J51GJx/pgC9CD+/KzZY+rvKYqn5gzzqIR3NYrotm1GgxIRqS4t+7FmuphR9whszHGed7q
	 vMvFPvbMteC1SGBwqEXTnTR8XNQS3Gry05UYmBgWeacU/3Hy9MhLan8THdSs0V1udEhvg
	 KBFqFtEtfQpGcg1cpRmm9hl4hGnt5B4sBgHU+zF9ohfDWRBBeesWNTBI86xw/RB1ZfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=7sOE3BeRUI11QNVGWNbjOSPK6r0+cq9l5A19UrPENt0=;
	b=fAaNvSK35Dm+/RAll0NRFl76K0yHlvtuTpf1cW2q+y0x6+20YU7hLRIMRjQ/MxypRPuX
	 jUBClGnZp/tO1Ae8jJSOfR1Xpx/q8qi4KZQoBygWK9JW2dEsAaT6i6plgI5Ieg2DdjOa/
	 rBtaKlsgayyXNl6cGTdhJHOhzzJpZQTKPeAWM+b6e/AXNTAxqaBXvKQYmpwci8C1+zIOZ
	 7NL4jHkLJm17zXb+putOOpm7036D4WpyTKax6j6ugVeyzgm5jRdmpiFK0/xoEtEXmiclR
	 zhzo0TgjZV8IqAehsDtZVV+CqaTrA5Lio/kkEWw61q7ToXlYlafS33au81JWCnmBE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqDu8Y00;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63A6606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C63A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqDu8Y00
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso217960c88.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951804; x=1797556604; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7sOE3BeRUI11QNVGWNbjOSPK6r0+cq9l5A19UrPENt0=;
        b=WqDu8Y00OT7dsFFByk6qOFupehlCpjLt55BUH9DG0jju4BwEUIdVm2/jXT6dQW8zrd
         Xan+pn1tUl/V4C66OvmCwSLNo1r0kazdzFZoNS8OtNM5qpWwR/kxMfq9UcuAatKKVDij
         B0cq2ne0maliPvBad5LKceDiKoalYV/80we/HnDVkgqJ44T9d4obE4rizDPjoMn45+6V
         5oxuS4pYNAPp/z97b0xUox9PJOq9YSlU1G2wEUC2cG/3HymIcnuRQvzZ9DKeCAMkKEFd
         erppKiFxBb1l1opC1YzgBtes4xlgz/aJolAsrV3aOJFmaUP6DMBDtAI/Dsw8XHoI+JJp
         3Brw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951804; x=1797556604;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7sOE3BeRUI11QNVGWNbjOSPK6r0+cq9l5A19UrPENt0=;
        b=fVgWHcAY6RbFnGks0RhRO4XVbDStBscvU0AAF2ezaGJqgO8MgUPY6rFcWUw5v34ERO
         KXe5Wv7PyqnWC1T1tPQZy3c1860pokvsIez9UKORT2aiOq+x0kc/ZiCVFftXDSn3jlqr
         Xfrx8E0dPfxrEuSWvFkytxFiuB4U2V5JP6mTVLNy95VYgs3OvkuzoHR6Hhy/UhRY3KlK
         SBOzVJHpUwLHwTxVscg9kejLijiE+pmm+wPndeeoC2PCmgnhpF64qwJjP0eZJwbmF+G0
         kxENG1QxasqvDk9AI4A09KAwSHsiSXALCbLGu/YMj0dC+QGpvUyjnx6Wej6rRdN8tp5h
         Sf6Q==
X-Gm-Message-State: AB4q+uGDOPObOLvzpLSR9/m/HG/TuITy+vGJl8meMprlR2PgHQWraMID
	RldWDW3+01MpbmKS+cjZQ4+VMzVRqpkdNdeVbsl22DwdKtolo4prPU2zHZGhpcLbLYw=
X-Gm-Gg: AZFdTZfJ+skCKgqXdxaQAqV/ctzyARsHPFOosdPcG0G+QUfBu6ESBc8OetC3lIo5YPH
	5Cbw/8AtznA5zs/bFUdDTPsNEEIKNIT+rRA6oyalSqH2m0Np5D17cDno1SufsxK3+OEGIU24mq5
	z/LRLHwZbt4HcdQxxVG8w1he+7WpbaPrIdSE0aRwEvwdqImMfWRBwvg1ZymVvBTNNdy6QKihtaf
	Ug3aWs9vhe+Z9Se2HwOjkOqORobguFAPSL3fERMipbZnItDgh2KsjUvSS//oyDXiBX6zFP82VGq
	qbUN9jU7oou6FndfZYHAgC9F6olG0OTaY9fhDG4/Ppc4u1fYZZZbgqoffmc47lbVbWMkl6Hikoj
	b0PYk6kJBxRSN92ePhAKtPsX1cX56AkhO3isy0y1z6PwIuXGG9qZODyH8iwuU0xbXA5YWPyAbc7
	/dzZgr+VuJZV2ORnGn1pNz//O4TldLHeWn9V4naDs2v3HbM7R59ibummpIvEFiVTFVZbwGp1V6z
	jX2ICqNA9NIbmXsU70LpVXW2Axmwx9i3Zab3oEYum/YsUPZMjGlWoqJh5jTPQ==
X-Received: by 2002:a05:7300:324d:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-389e3652195mr1115608eec.27.1796951803762;
        Thu, 10 Dec 2026 17:16:43 -0800 (PST)
Received: from [172.17.0.2] ([40.75.153.33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm225915eec.18.2026.12.10.17.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:16:43 -0800 (PST)
Message-ID: <6b1b4efb.775eecd7.5cd02.06fd@mx.google.com>
Date: Thu, 10 Dec 2026 17:16:43 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4694932778362463967=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,v2] a2dp: Don't suspend a sink stream on our own
In-Reply-To: <20261125170224.1648830-1-simon.mikuda@streamunlimited.com>
References: <20261125170224.1648830-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4694932778362463967==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v2] a2dp: Don't suspend a sink stream on our own
   Pull Request: https://github.com/bluez/bluez/pull/2925
   Created:      2026-11-25 22:47:34+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4694932778362463967==--
