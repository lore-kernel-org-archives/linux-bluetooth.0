Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765859;
	b=QpPoKTcur/mMyZoVMx7A2rbRFixgo2aawpJ7BrFX6eL7NyOcvx0UuOt5QwAfCSTH4K41
	 rfF3mDc1ol11R6rsN2cOqMHSrJN1lZnPV4dILLuQpfsqAfqHcx3PJiFhbKMhgUmBP05K8
	 Uf/lYJicEtm+0nCk5yIsVL97qnUZSbY+TaIm7nueU/XM8Du549Z95HHRsES68r7GNL4gd
	 CfIEZrxrHE+jVBS4ANgq4MmbiDrZICCNeOVJk6gcbFu59CUEc2gxE35C/OIfhRxsjee29
	 cmzO7AR57YX8kZC1UWwwj3uGWas9HpzlmIIm1CHadCswxYkTjpRby/WEIIS/rLcke+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=VHo/6Dim9rTKP7HdUSRYZ9ufBuYKZpAcBqoLzf2TVdI=;
	b=Pvl2c8H18zPu5K5FViN3S+Z+z0WwbLYH15HAAcET7LE1OeE8cwEqsROOvQk4GD+kQzUp
	 ZV7Y9ArAc6gLqN+s2zLGnqaceTa2EUZ35uvMuDVjMhHICD8Kqzh0Kt3UmLuPbQyBqT/YZ
	 SQoClhr3KKiXxOUwL9dzw5X+8Xj4OOLIbrolKbvkYYZKnw2vqSaeBlyD9XNgt28puUT9L
	 4r7m5wfCp0tUY/pnx96GH07+rHqAwfHahy7tv6gq6wN/wm5tDnim9U9LAUeee8RizIL0z
	 iVmAaqia40PlLz0Ath/NhtcPexVbEnGu1tvOoA2FXXh3vkFEsrNtJAHdrgEYk1rXFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sF75Xj8l;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C3E606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 21:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C3E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sF75Xj8l
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b595601695so691387b3.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 13:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765858; x=1797370658; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VHo/6Dim9rTKP7HdUSRYZ9ufBuYKZpAcBqoLzf2TVdI=;
        b=sF75Xj8lC6Zmdkit6PLvDc0ewh/IvINPeKTE7T8/ZOGttgPOQguzmuv+HiyVAGdIGe
         KKL+yWgxeFhXwwek1aFQeWNQMzFFKUv2s+t1kXH3rq08i6F+FBxC+HFLUK42eAqvZjwX
         VyF8eezx8O8x0rjDxUAl1ktgj9+Pzmox7NDduM2ziey3LADoN9l7ADZTYtbcy1OXFnyn
         PIHFBt51NhNJDOf7pJM8lXT4GB1FC4BAU94D1CQ+S8pZM3RpSvfuKsr0zAUwhWrjinpe
         Fd/1eLUpnhBjBeFmAnOFbDugDkq8RERx2x4PnAFmYEV/X2zwkvnvQg1+s4Da/tm53erf
         5Pdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765858; x=1797370658;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VHo/6Dim9rTKP7HdUSRYZ9ufBuYKZpAcBqoLzf2TVdI=;
        b=UGRnbN4fskPSbgLVWrhPEeoeAPoWVAzILjGEbQEq2boeI3Cf+/Tmgqy1ieI8AyMtL0
         gV71w736tEyiZo8O16TO/eec6FFRw0ueB5GlwRUMoyWs6U1FcrqEmc8w0Js/cSJQPEiD
         FPvEu3vsqG/+GmfM65lfaxEANVs7EuwI058XQXBNZEunPubuZIInVQeGZMh59SuE7SgU
         OGKkIpP21rTjfKtWbVBuZRb9d70tg0BzpsrWjleSCw+NLmtxxJ+yywBAzu8UpclnMa/Y
         6qDmj8p4qCN8VHqhgnGMNQmItns6UNg2+MHRvPw0ZjD9sS+gEj4hTukpslh4K7zErLh5
         moGQ==
X-Gm-Message-State: AB4q+uFzryyQFrLnozmee5rjqWuaxClSF3UttCINtP4ltewWJVBPyBYv
	QuXWanrNlCPiFKIFDuxFQYq6A7/QQpP2Gawx1F4yegvGk+QMtLft+xS17K94SA==
X-Gm-Gg: AZFdTZeoXRZ4IaPXJE5/uWfb0YyByhmklwabdXubsoB7JgXKFKkmJfqvJeUml/dH9D2
	jkcF6OP5zeG2wLUHC1L08enpXJzaXGSngdCCuwg7cK36zvdr9+PlOiuFjVPCsIcaAGKjGKghgzn
	MaXbzr5F+xaHnSYx3CD0CJ7QhOjFIxDkaUaTltKYztxyWdMnQMlw5GfZcScqEAP4erXYV08LyOF
	i2aipaR5xhaDmp5uZ647YV5H7Bxtq1EOuEGdcO1RTFCQExFu7hgdz7mrrXTCh6GeERyVt31V7YH
	tr0rUDk3nVlq/f+/gy0EWI9o5OYoKO9ZcS6x19wRnoC3o030w+OUeByVUGffjOkp+HWRqkjnfY2
	jXqvYMDM455AdVGrF7A9ZJr86MJqlh+KhYQnYYLqDzcy3XSA1GPjF/wJA2gAIFIw8+u52du5n7r
	+J3vjGnZt9c4dIJqMflGuIGrQY+TJrmg0elUmdDPv4YZFPXKdC3BOestgC6NzdJ4WyUHUleqY0G
	dAFQ9IukqD3TqwuUoRmZXN7Qz3gIEWPn4Bj+JXdiPPqG41neRCYccw2KiFlbZl2zWRDP9qFhQoO
	H/TbAboi
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr181308d50.3.1796765858422;
        Tue, 08 Dec 2026 13:37:38 -0800 (PST)
Received: from [172.17.0.2] ([51.57.144.214])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb12cebsm382173d50.19.2026.12.08.13.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:37:38 -0800 (PST)
Message-ID: <6b1878a2.e9ea35b0.1309c0.bcc3@mx.google.com>
Date: Tue, 08 Dec 2026 13:37:38 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5997230721915208486=="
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
Subject: RE: Fix GATT over BR/EDR
In-Reply-To: <20261208132804.1892773-2-simon.mikuda@streamunlimited.com>
References: <20261208132804.1892773-2-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5997230721915208486==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235692/

---Test result---

Test Summary:
CheckPatch                    PASS      4.27 seconds
GitLint                       PASS      2.80 seconds
BuildEll                      PASS      17.61 seconds
BluezMake                     PASS      265.34 seconds
MakeCheck                     PASS      3.60 seconds
MakeDistcheck                 PASS      133.39 seconds
CheckValgrind                 PASS      146.52 seconds
CheckSmatch                   PASS      245.50 seconds
bluezmakeextell               PASS      89.62 seconds
TestFunctional                PASS      1098.94 seconds
IncrementalBuild              PASS      392.91 seconds
ScanBuild                     PASS      954.65 seconds



https://github.com/bluez/bluez/pull/2997

---
Regards,
Linux Bluetooth


--===============5997230721915208486==--
