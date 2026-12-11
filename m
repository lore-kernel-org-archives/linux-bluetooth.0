Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954584;
	b=ZcndrZMJuXfNLh/KlAodWQqSONqshrmabyZc4OEiiFOjRUgMVZtQFLTC703WtcgCHQWm
	 LYEtsXEo5lPoIy4O5wn/OBWRQppVPXwXQlCfoEzykvP/ROJcQNj40JoQsTExnAXn4u/dI
	 1/0e89GLK7UfDIeYG4YM8AX0rcqwO/L9PO/ul6Msf/D/3DWiop2suRhcSJ7f3SHXTMFvz
	 cym6B/+MrFqE6/jSrJTTO8N4dgqKlccSXZAnV17HFNRbUIs1pZOg8vLzNdQdr/0h/Df9P
	 qqR+wYmkSoOE3QdSU309Zg8gBnqfGYm8uTmx70zfls3xb4TJXQtHBQqDrYfoqrUdkRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=LdwodC0pxlrwOtUR5a55uW/FcAxGVbZJAyBE2Lyk2XQ=;
	b=YoiwmaJ3ZVouhJc6/1p5ugvZHJtNE+uA33X8tCQ7yCgdUGuUoDDzJ6fFTmYSsWNoMlkv
	 U1767HIyChWcR1Y7bGtcYOZ8BmoNWkLH3/yBJp8RheUmdtgOkOjrb34aQuid+xNSfaBDT
	 cg2e+YMMTTzrIRVTLqMkSD3RbX/e7Rdnd9allS0S/vTPIviGZ8nMnUEX0NN7FBjsteVXS
	 9ngYTV4eZKw2YUin3rXBB2OiwXRuCXqmS7GMcLLUkFtZ1XI9sbkryqRHcAecyJFRPIxk0
	 5khVpFvih1AFEQV77faU/bwtUbNpd4Gbbj2nLFUvPUTz7gv+IlJIdbEUpUHVW9DIegA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpH2DeIw;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4490F606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 02:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4490F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpH2DeIw
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-717080a2d50so627947eaf.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954583; x=1797559383; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LdwodC0pxlrwOtUR5a55uW/FcAxGVbZJAyBE2Lyk2XQ=;
        b=bpH2DeIw10tOyLoRGPfJUr5XVKM5L/i3Uzdu1jgCuN4HisJ22l3DhMx5+YlZ/cWU9K
         QACu7SwVbIfUu7msIGtDw8j6Cz+cAuSmynmZGY5CoRiLAVLrgGLAYDu09CageTVfQPfn
         7wogYojm71pwdMz/VajklV2q632o0XJM6obPRD34YYbyL8wyfC+wqXUrXJjSmlRKUdSa
         5Tjk5RQv/Y/qNdFYE/woBkdYEHlHvgsRhNa9yjSyRu+fURMlISxTMRW4NlvgDSh9/vg2
         1ofmF/H8DkJwNr2Fp5o0G9nhtKGT5hW6guQpqCjrlooie3+Ds4rklyw8slC6pCdjDUw+
         hYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954583; x=1797559383;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LdwodC0pxlrwOtUR5a55uW/FcAxGVbZJAyBE2Lyk2XQ=;
        b=w6jkgEqzrFy0/sEjqIkz8+Ws0QuXCOhngSYlzbxDCBpMl0UYBBlSGzz97bN+EazdSA
         zfk2K+cW38xdr9MXh4un5PQXl0Z4ElO+YTVjzQZMv3UKy53MIIElKdIYv+NQRlbzb5+x
         mUqUBwMoGrxpFiMJt3NS17UevFHjbR3Ne1bw297zlc69yif8CgQ2iHn5mJUEaup08qJA
         q09+Ro0Zs+EZeSn+pESL8KFHsGuIVKp4MFL2qtQ6pGGuKa5HBs8MddodlM0LhPtFGQ18
         Y56M88iZI56EZtOp6kc94yW0W2pcW5jo2w5qavgQwu0gqTXSZ3sQNwoBr4DuwA3H0WNA
         u6nw==
X-Gm-Message-State: APuU4Z9UTemrUUVC8h+n11EVVvKLkHki2Q1t+iLHtlaM4L2uRj0nRrS6
	5vmedZD7lwnIHZiLnA38zVscvvlWtt5GdnwC2XkS9ppShvzHQwMKEbcTmkZzW2el
X-Gm-Gg: AZFdTZe2QE4pZ9tOAeywsmH3RDlFiZcb6E8am1NGfaQtftenIe7cWuhubCSuQj3xlXj
	wg1veiUL5M2AWPiqKvXuUgZ7UpCTXvlKodpEAzWHnkrrN/MIyafwA34tuXZdLQUaAk03KgXVez0
	kBOcdArk9hXYi6uQFvyYWkDcX7T1gSdopr/wM65hD9wmysVytk1M8a2j34sLlY7q4xepuBbE2Mr
	BBfyxOV3d7As68pm20oL6h7IpyAxX0lxNfbJnwcc6FqPZkwdy/cJZROj2O+et2uu0DX7GU9QnoG
	4FivaSsZ99g71cgdm3ZDaDz9B1m5neoWzYqe6kL8UaPNkjgRkEaSgxrA1vFU8WGEVrNRX/tba8A
	Kv5vKwTJWFIe3aA+HBh+CaNCtwHxOCAgi4t+nXdIteuxC3IxZcqyoGUoogFEUB8Psg2yJqTqixf
	h6VLOGpOU1zulfLv4XOxJBRs/RU5PsQdOzFP4WMnuwjZvTJ0OkSxcoUoOOW7cPI3hrErU+UTLZj
	Olj7mCgFZzG6x00DqBr453k47bT3vtBsWtZIWxVAWM/9j2GOiRUGxNNNmFeeLPVm38UAANefxFA
	LlDRh+3b
X-Received: by 2002:a05:6820:1620:b0:71a:fdba:b5a with SMTP id 006d021491bc7-71c4cf2b320mr769260eaf.43.1796954583185;
        Thu, 10 Dec 2026 18:03:03 -0800 (PST)
Received: from [172.17.0.2] ([52.173.221.35])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460dbf2d7sm176798a34.24.2026.12.10.18.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:03:02 -0800 (PST)
Message-ID: <6b1b59d6.f1ac4292.1731b0.7e81@mx.google.com>
Date: Thu, 10 Dec 2026 18:03:02 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1250722852948827881=="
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
In-Reply-To: <20261210103224.491173-2-simon.mikuda@streamunlimited.com>
References: <20261210103224.491173-2-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1250722852948827881==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238143/

---Test result---

Test Summary:
CheckPatch                    PASS      3.41 seconds
GitLint                       PASS      2.35 seconds
BuildEll                      PASS      13.73 seconds
BluezMake                     PASS      192.94 seconds
MakeCheck                     PASS      13.01 seconds
MakeDistcheck                 PASS      107.14 seconds
CheckValgrind                 PASS      227.70 seconds
CheckSmatch                   PASS      180.74 seconds
bluezmakeextell               PASS      62.60 seconds
TestFunctional                PASS      927.12 seconds
IncrementalBuild              PASS      217.27 seconds
ScanBuild                     PASS      673.13 seconds



https://github.com/bluez/bluez/pull/3020

---
Regards,
Linux Bluetooth


--===============1250722852948827881==--
