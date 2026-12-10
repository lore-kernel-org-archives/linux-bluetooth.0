Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889507;
	b=3Tz1wXv1yajB4bIMMgT8o0gi1oyC0KCNxjbDZNj4AVIw8jPUgL1Ym1gHQfb5VvBx6uMt
	 NFL410Bi3NnjRomTL4Fgoln1d3jz6+Hi6B2UphTs+4GQg95xW2nMy0fL7XUmNpRbv4ytA
	 nKJgJQvJLDza1/kjK/CgpRhRWi/gS1vFJViRhR6C73ePIDZRnCZP2PQHajOTNcfUnEG0u
	 hN7kcwJRhq5kGKaGeu68mxAsLnX1NEhIO6z/F+nGBKM7WW8MNqCYTZXvGqxpK8M+mAI5J
	 H5hsOz+BrpkdDyahEPO3z++DKf/GTZ3udxy4Ws1WkBPN3m0JIxtaZ3w3PrVs6zCoO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=TWk5XTKLf3kGCCtNUqFJynuuyXyIF2rvYMriiMd/Oeg=;
	b=GDxiLFSpwuKJ4TLUekIRNKKyyjFUgov0s7YNIPySYm2TF1t8H/6jMkPauoz38b4Uk9oP
	 46ZvxSNLXuJCcScX8l+4XXjpuDjiYah0D3UcXnNRZOj10iWQwcRDTwm08RTRT6vU4d18g
	 c964YI/9/JO+s/nv/j2MWDCMxkEpZZCGLN0mkO4gkKdDeI3XknnJJtLicpUsjwyTqBu/m
	 Q7iPamfNMxei18zM4y8AJEIGR1W8DQujmApT8P1Fz1QrQpL3rXgk0oY0uy6djSIEM3Ev0
	 FU2wrqZeX3q7EOliE3fs7XZj5BaCGavBVfxurhF0ffT2qDxICTnaoafS4u7SiLfZpIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3uaqJdL;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E74606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 07:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3uaqJdL
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso843665a91.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 23:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889506; x=1797494306; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TWk5XTKLf3kGCCtNUqFJynuuyXyIF2rvYMriiMd/Oeg=;
        b=b3uaqJdLR8H02wtfMqCECw2mIfKVGI5RCqQJKPXQ1FTHvm1/1x/BuySn6i3Ve8V7i9
         Dsjw1Cc18QSLVne9cTGpu4kex0O8Aop2HmtlitEuD3qA8uYeLnsKm3QeKnb98bpB3/KU
         8SqEKOql0YEZ5vXZAvpWUxIar8tlwDzm29/cybOVk6SXz5MRG0OUI3eHp5AUE9jwDF6n
         fWvOYCJC2dr+c0DuDSnn9OxANItANr41GD5RgPneVQa0nwiT2nkSYTR3VhHItVJ7wNTS
         Rr3+8d2Q8CbHZ8ajaCZBd5ieLLrgDKAI+Q7b9pzYdJ/xmug+IhNMh7fwCDoCTV63eiNj
         1NBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889506; x=1797494306;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TWk5XTKLf3kGCCtNUqFJynuuyXyIF2rvYMriiMd/Oeg=;
        b=jEB+JC44G76eWJ4XLiQeALqEUix65aOFs2jo79teY6gqEw3gw5DEjqRGK1SJs4qdSL
         EzWfxi/ObjhVvUfokTItr3leA0UgI65Bbg7gyMu/lf+0KO9sjKtuqWd5xIScd3C0jQzE
         ix5kizApYqocEd4F8zPivwE4ztIRpqp2DrAXYrwPHtW+clYLIgJfjFy1W11AxIVVjVcY
         DHeNLdRX7upFAsSkhwiU9Y8pjj6UwUM85TAgTVqrbkLjT2Lc6Rz3dtirkq0W/K06MgVM
         hynQ6W35QzPMDp67flBT4aWjKqceKRlJOQMlOjZlYOL92S9RDrLDNh07ZUQepe2iFLQc
         GmIA==
X-Gm-Message-State: AB4q+uFZV0zA205We7BIcrmHmOr24JwqKaJq0Ww8cTH7PXbiH0T14W2k
	x0evcsG7miKPYXVq3bHsi9byJybby8bwjgV1aWuSBv+u/aGavVHaXkWK7P6I6g==
X-Gm-Gg: AZFdTZd6zWM3lm9HhkNdFzlQgzKSVAFkS+aKFLs6V8c63VrFN3gG3RqEv0M557/XL63
	0Z8BhhPLi2aCbBdd9EvFZYqoziLQ6gDIzWChapzyNkliAzGtG+6svxaQ9Uh6QJ3ifrnS0XSrtnG
	2PozN2rKGkkcpDLm/W09TJ7dx1XX0dER6vR2dXVqXJu3CsdvWNm0YOzOJdxc0Anqd9lLZ4O0JWt
	n54YGeOvRk0Fdsd7taDRJd7Kkzc27M6j5enYHpNWpufh/K672hC3n6SFboj+Fv65dyBqam/NYhR
	AtPZj6bwQPvS20S2VfA6M/7kGAUhFrOks+vW0O17vKH6YyiMSJ5VaaAUi3XmT5JR1340tVuPvaS
	OE2l8HH5kX/CdKNlSxgIlE8FKa2qGAVE6KvnkPGkItSKc7R0rulUHVIMUrakseHsJwtuO8XqbiR
	ZW2ThLgP1a20egT6sbcOmdTV3n1go1Lxyaacx7wH5R/E38wEgsmJOFLqifrefTC6Jz9ZJR6uznz
	bdkq1CzpLHKGufW+KlvXi1CU8MLO57jGR2ak7HTTLkGE2I8/rOVIq4CYTMqPUSx
X-Received: by 2002:a17:90a:d44f:b0:3ac:a1c7:20fd with SMTP id 98e67ed59e1d1-3b86f39c5efmr5626657a91.4.1796889506137;
        Wed, 09 Dec 2026 23:58:26 -0800 (PST)
Received: from [172.17.0.2] ([20.109.162.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89ce3a96csm2795447a91.0.2026.12.09.23.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:58:25 -0800 (PST)
Message-ID: <6b1a5ba1.8505731d.18dae3.9302@mx.google.com>
Date: Wed, 09 Dec 2026 23:58:25 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3311692511147433601=="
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
Subject: RE: AVRCP browsing fixes
In-Reply-To: <20261124121904.3267700-2-simon.mikuda@streamunlimited.com>
References: <20261124121904.3267700-2-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3311692511147433601==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       AVRCP browsing fixes
   Pull Request: https://github.com/bluez/bluez/pull/2899
   Created:      2026-11-24 19:54:06+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============3311692511147433601==--
