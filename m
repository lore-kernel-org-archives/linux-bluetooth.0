Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792625;
	b=tClLUeLt8unj175ocO57ApQN8E/sqdU7SjDG9Hbsp0Ie+CcaSDvh9woWSelGD2wMcVsF
	 TGMBHqu2nzZD2aOLOKQlTS6n2ygoWO1oAyhjQiGb+MTY2LW6OGREHAHSO2ftLbK67vTtZ
	 j9ajkY4u21Gl6vBB5LL5XcNOPqDpl7qOWvckITNEs/zbRJhVyGQmkuTrj/yWPz3ItGdv3
	 4gaZ51lD6Hf8Ztap6HmO0I8sTag+XVNrb7C2oGLCwiSJbYQ9ZQ7IKufqF4F2yeR0V/uIz
	 BV5u1orMk6adry+8tppX+G47AapkWYtJtDDp5RqgDNE2przrV3HyRk2ETBOYH00SSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=dhTDSrGVRi+D6FZQC9dZsKB/NipAn3GUq3PL5zhItEs=;
	b=CxNOFMFsSMuG/pG6KxaqaJZJokBv7L2WulWE4z9RSBuJgfr/mXhfYuplJEnZl25pbsLh
	 UCok9o0TS4hiEJq1idmy7FPC3Y/Gs6OqtQsEMA2C606NkgEPfSzhog+zrlFQLxb/3C8qc
	 wcHMx+G+TGubn5imhpU+0FwxsxHyCXZz1uH5pIgYntXRULN3P6kDBWbjXV3RjoGy3r6Iz
	 z1B6/PJoqJ21JPu92EJmin9NUXOOfje5/mwnWV56RAdbyt/3pkuB6VxJnC6pX0r0iFE3p
	 4DJ/Zo3JtiSNOm0h+MymRcLlTBvZOdZ0/rGTcmfmubnhc2KLcapTCLFcD4VeHA/vSdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwkTnz5V;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAEF606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 05:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwkTnz5V
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94961ed97bcso64716385a.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 21:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792624; x=1797397424; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dhTDSrGVRi+D6FZQC9dZsKB/NipAn3GUq3PL5zhItEs=;
        b=xwkTnz5VaEWWTkb+JCwYMpSq5ZimYZos5njM9VzQkmJTAvlT9gjVpEpr+FvIxkKBU6
         ZKX5z8+YC60dumNzoZo8CgK+x0sKsn63Qurj+9iG/T4N14RjyWj+D4hVH67OdSkSsHgp
         voZ0gFrwjA8ghUttaQrf7LXHrEP/oxT/RMeky/dpBxdy9ePZwWhY1A6FXHtumY2mrdVe
         8/udvbJ9Y1t1ZfPjwFApcMDz0zm4/8hJSNqIxUjN6G4PifbajZdIMVrBQ/FibJ1U9q28
         JYXisgnMonbt9iEchqchBpPAjoiEO8hQPK/Pq4dTEyi6wSeVEHRSCdGWwOitp3BX06Ec
         2Jtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792624; x=1797397424;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dhTDSrGVRi+D6FZQC9dZsKB/NipAn3GUq3PL5zhItEs=;
        b=mACU6Iqt7H+IJ+HbFe3kTOxRggVLfGYK8g1+ysnMGn3qhDVHK28D0wlAxkltiV44eO
         3RyuD5lzwmGwdq7eICckCOadtK8xsOSD7P3a6+lpFYCZIUiilEuhWyMqc1y9Y7wSSfIq
         JuEu5CUJVmPhAjFPzhFTdT7QIqB1inDBa9b+irxOHOZH+1dlZiaQqThtCPM/i95jVX3A
         1zJmx83DMi23f+wncn1p/6UuAY68USNy1350OziHeplEI90+K4NyYklMEUjCkrgyrj+y
         6VIz3cH3Ly3zMAxeHr47doHAEJLYqkmexWq6VyXXOhHWAVK0v7mReVasvUL+TaOCjAuv
         jvUQ==
X-Gm-Message-State: APuU4Z+H5fYWDjDuLzkgknp17KuZuy8mfQGDk5MSW4686+piZAl45rRD
	9J8qQb6ctb6xb8APQOSQdo6Hl4LjhsJp2tS76R104HgNIAanD2/1jcj9+7baRQ==
X-Gm-Gg: AZFdTZd5O0oWqKuZ5EwQmJ9muMo5zoHD3KMRpefGrWVVUMh815LF1bYn4BT1yN2cdVo
	AxXohn2yT1tyKtWNZvCMx+xTTqryzXAHHfOQaVj7YMmN/2VNu7T7LQdROR9yqxdxXRlr4x51+7O
	JX1W2PpHvh3h6jcjYDSEjmtMBlj9LasPQmEaUixxhwNePUhuTEvMEKyuGnHQJj/bVI6pxKaDhZ5
	0Xx/p1SkoUHJFDmTLDR4thwlVTcrlIbFGb832n/wkbo3g5ilnBJ4GB+JAwFSd+ww9nTYc2vGAws
	BPp+bFqBSL4+LcsSC0rvFWBbwdhiuAPenRRr3ermpOtFAGDL6/Cm71fBqz50j0N+1N7sKw8y07N
	2xhndn/RzhqMdLBtpovP+A62yQ+AK67onggh+h7T5xLaE5PbvG8NJrE15Bb2Q5g+1Mb+8VAqkER
	TBymvheVCbWkydSlZAIdsOFFDXmDjTiA5z9XJdJVsY4KFTTneO2T8HdnZlHnn6+NCTTh3Fy/947
	cXvfWoV1E0/WiaZ0gOVS032rivrwzxiHI6K8tS0eP0t4aicO7Rb7rKrnusXQQ==
X-Received: by 2002:a05:620a:1b87:b0:93c:8e3f:3036 with SMTP id af79cd13be357-94ac2ca8de5mr304723885a.4.1796792623653;
        Tue, 08 Dec 2026 21:03:43 -0800 (PST)
Received: from [172.17.0.2] ([13.92.34.148])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f90b8sm93322985a.8.2026.12.08.21.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:03:43 -0800 (PST)
Message-ID: <6b18e12f.ba263b4e.32cb89.709a@mx.google.com>
Date: Tue, 08 Dec 2026 21:03:43 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4298195562168853168=="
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
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: monitor: Fix reads beyond advertising data
In-Reply-To: <20261123222315.223450-2-rolandschober1968@gmail.com>
References: <20261123222315.223450-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4298195562168853168==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       monitor: Fix reads beyond advertising data
   Pull Request: https://github.com/bluez/bluez/pull/2890
   Created:      2026-11-24 00:57:11+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4298195562168853168==--
