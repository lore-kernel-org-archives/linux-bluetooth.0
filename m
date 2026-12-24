Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146228;
	b=yD0JAjb5Ln0GVrYJPjfNnHUsK4rIGzBQc99QvdPjYta+irAH7zxjIcVAq4vlpb5UNanT
	 MYnb5drdOJJHPgCTZOFQuYDfTfs0ddpwsNgZpzdfknG+LxYJAjomHL5MKAmseVg0nieSS
	 I6CAmuLYBHAkf6aYyYZbbKKfeF6jmFGaJkcaJf1DiI7VjuiJKquo1jAV84AMpOHlmQEq6
	 kvGpsmrrZLZmNi1KQxLf288u1JcAyRLiu2oPZVGBxEAR9W7H3Id8rFbKbJP02YI2cUE0G
	 /zwR2lMBJZ0UQ4w30ZZzgd9dv+up+zX55jg5xU7p8xeFb7cco1mjvkJFY6Nkuo1kkoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=4PQz31C6ixi1sNwJIG8kPAnLVv6AdZuLYhPVsv2l3qY=;
	b=R4npSEeZuAAc9IDBQHzd1nZ2msxW+JzBZq91Z1XuftsTMA7fyTZyytQ5LmwiDPKF59iO
	 l8RyHDLytJpmRhOUTOEMeYa/0Q0ciuVUv/JlvIUuSi4yOKsfDYJ8CjSaGhfMF6VS+lvgI
	 rNKz6QLk4szTbgk2oKh3FfbvaD4y1i8xZBvkP6yc3nbXHW7ipBQQOBVwYAcd55ak4gec1
	 Hy/S2MbCoyQTqd8FAuUdfEmaB05CyolbUQ0PgoXiGr79vFFRlm/jlrcZTXcDId4SujKk6
	 bKrxGbSYzxQsII7HyPLnxCaiOY55jNWmYcOz0VceTdnUCkmbV4NJf6XdWYiPkaGKSzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UqxRsUcS;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BC3606A33F
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 21:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BC3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UqxRsUcS
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c95320a9fso410924485a.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 13:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798146227; x=1798751027; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4PQz31C6ixi1sNwJIG8kPAnLVv6AdZuLYhPVsv2l3qY=;
        b=UqxRsUcSnxlq/Sx3NItJUpypzzucLBNP98DGBEG32pjcRaqXyT0d84KflIYUGDHA2r
         jD7b4PBvOT3+wBb8ZqLuIebb7IWcAteMbAVCavJaPH06/18y5NjGa65udAH8mLcWqiKc
         vCC1f42tuPQrUAbEzxDaPiwXVwNIkxZql2dG4wCiaSk3EErEL2BAm6oPRt1xLhGU7Duq
         8Cc21j8eLONA0VFwDw2QLOaNnaxObypG4TQpeoLTl7IzTemGVwZgCsUa6EQ1Shce8Bth
         ECVUDtZZ+tXv4wO6FFa2VMc0av37B/9lZtdVH6um7VdVfNmKMhZeDixXNlLkyuWRX4mw
         0YYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146227; x=1798751027;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4PQz31C6ixi1sNwJIG8kPAnLVv6AdZuLYhPVsv2l3qY=;
        b=1Xp8EvpV4xfkVSDI80YDLjmGEgX/WPlvRC4tlh9H0gcJLHa+yHbpB3chROpQCpZ1Mn
         cwt0gJ82ROfILbRxi3uS7l1JpzcrkNPxkY3BkNbgOJDRW0jNyJh6+EQlHAM+vAOhtRjm
         V36aeHBV2Aa4BGmeLhuyW9C2A5lsxIQidAFSdlHbwhTnFDNDoz9n9yXYHMY46eHOPH0Y
         GUeJaLdWBg00pTauAAzPOIxVJLy6G/dLmQtWmqLOL55WFJ1dCqgwWS9Jw3snGVX+dPud
         Zsvs1MP+VFrfFK/6l/WvyrGS+zZczXkppJ9TYFahkq1S7O4Z5X1YKi1Yi8Ey1EaHeIzh
         UOWw==
X-Gm-Message-State: AB4q+uEs/E52vUelHMCK0Dcihre0EXb3HBQS4TTKyUCvcGbeUR6FUGgl
	wdHNVk1eF+f6bJAhTS8SGLPCKoVCFTvxrF2xOR3YxVp07f2BUbWONkWCR80eVA==
X-Gm-Gg: AZFdTZf2uUl7Ovuw7vF8K8T4k/RbPQezH8ttjMeNeNV0ioOSKmhj89a78Ruc/6k5z5A
	h5Wsg4iRPdHmq3q2Kozv6BaivfJ3mOSZncsTAWOCP3beoymDde0TNmbd0En8rHG6chYhz5/2Wg2
	pMBsAVvRWZ0dqOVu32bzqgVN3o2YZq+pz8b/mjkpMq/2dUZdXAreaSarnBdlhwjgr6GMYr+KRAs
	cf0ZNnkW5rHGJFauRTMpJGhszYZwQmH7CyLmiMlB0QBiqSeZ+oiyKIrQdi73xskKuxZSYvogTFD
	Slosvrwq2H+GGK6lyZWSswIDgUKCGfpqPz124Qy7a4dnE2lsUJjySPrTFtcPpmuPKrHMHRu4fuT
	bOzoRTE4YloRfvVpwAWLEUVtHh46gC30x/kssb9fZX+2FDywXFwLFZ3og0yv+Rp7BU85kCftlAe
	lVoXAt8OGQJzpcaR55UuchBm7T2XqlNE37oXzlTw7Uhsfy9Mnp4hFVRq7fMBYwuu3QZ8Y50LKg6
	KSszYAzmTE/Uv561FpB5MWqfbfnrlX56RcazdyTtxzVKcwbohEmKlrRPyGm7i27rTWtW4hm/vjC
	ksHvhq0BjA==
X-Received: by 2002:a05:620a:4002:b0:94c:dc76:b59a with SMTP id af79cd13be357-9562ad9207fmr1920498785a.30.1798146227460;
        Thu, 24 Dec 2026 13:03:47 -0800 (PST)
Received: from [172.17.0.2] ([20.172.192.244])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm1359263985a.6.2026.12.24.13.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:03:47 -0800 (PST)
Message-ID: <6b2d88b3.c4cde349.7c2ba.433c@mx.google.com>
Date: Thu, 24 Dec 2026 13:03:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8962704817321517999=="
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
Subject: RE: Bluetooth: hci_serdev: fix hang when unbinding during setup
In-Reply-To: <20261224180843.4019872-2-arsenova@a7snv.com>
References: <20261224180843.4019872-2-arsenova@a7snv.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8962704817321517999==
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


--===============8962704817321517999==--
