Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393221;
	b=zQeMOPMN+y+djfJoO93s9Lo2oFpgOpSwxz0aRaBqYD5yp1EP8njZEQ+vjrp9q6NQ3Zhr
	 RIPOFD0nIbczCobemd/HFVk419x7zxVz0EBo9hKLevQijUTp38hMh9IvPcodJoaGoegvs
	 MuxZlLRN/Na1R/RjCRfeDj9pJU5nZ+07VQ0S1fOHbjqueuh4BiTKz7e5UFZ4o7OEhkYbq
	 RMKjZAZaRGFfOkor1WHe0cYtkmAUEggVow1OwuFUJnyxVHgdwQvwc28WKBfvHwRwYBl95
	 8EVGP6k56+wYnTpldyA7GgebyKEKor2LcThRwqB5STV1M+b5a9ZxNvzBy1cghuMHTVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=/QQpjNSOtYWhTSsQ5FXclLZCxdcNIMYWzkAsvpekhJA=;
	b=LfU6dbpC3COPTs9S4Y9LaIa4XGLxiluO+ryXpAJaHlJalv2B51diXA8OhO7rGESKzX71
	 QeGTASxPWvEMonsmzWipZ9WIa5ZUxiFUguCJ9TLNNyS/6CVZXym20sm1BwSb+RSuCLM1h
	 nQcUwVDa/ZMYriVAncc69WQCXPqoMnPLxiNhQcaq9g1BAsgEluFlqWoAL/mQO+eJWlXlW
	 JtAxiWF5c8EaysNse6MpixpBswr83naMp/3pN+9sGVgdPWYakgHVpY+h9u85wM659OjwY
	 ozwUTtKqaC/3FXAHCVR6EPZJM7m77lxt2V8qT3HMT4wpRLzg0nVu3AkFt1iIFscnU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qqijj9ay;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7544C606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 03:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7544C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qqijj9ay
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94a7abed56aso147836685a.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 19:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393220; x=1797998020; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/QQpjNSOtYWhTSsQ5FXclLZCxdcNIMYWzkAsvpekhJA=;
        b=Qqijj9ay2XCRkOVIHrJFuP2rM+4AZlno8ZLBX4tQfy0/aqO0HKbeCsDu2u4L5Lj0lP
         9zHgUIWuC2CMI6EMm53d6BVy/Tg80YzsI9vjCZKHoB7AI5n6taeNeGo0Q5vII2he8pEY
         /+g3uD5bRTPhszscby/3g3B+VPNclu4LJ1iN9z+7wQn1om62cmY3wmdzNTedbeXDAVI8
         Q2z6dDHbRNBw+LB9F8TLwn+F6hkV8O6GY28OvpzLCAXF3bWIC55foKFpLV4Rl/7JAhzw
         5BNmgvARkaxnkUG9Lj/picRMqqYHEtbKpJtRmNh0EQ/gpUU+/Q+A3dftesrdldfTVcev
         H96Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393220; x=1797998020;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/QQpjNSOtYWhTSsQ5FXclLZCxdcNIMYWzkAsvpekhJA=;
        b=lfDu1NLEG2Yo31fANwHZjf7C6xzgV6L11gTlIyTKEreu9QrsakSSDT7rBBJZKwbzoD
         0XtLfCmLS42uHQz84tHGQFFflyp2drXmxGSMEuPoooj5ZXwWrW+7x0aWGQt9sAyFmEMb
         l4i/sDZURgmHDxiCWxfy01HfWgdduTye8IN6ef24rGSk7wv5JHUWUpdJWnVLt0drgLSa
         yuqQMdbUSHZ5TmZ6zivq50v/Ubdd8GxkVvwa6ytSRt6VaBc2kwmcTkj8RpyDGp/820wF
         A+ZKWp5DlqKvKJ5axZOC7nybrpBFCYTGWJmKltQvjdmbLmtAhmLNshCa6eEWCGSpv9FK
         izPA==
X-Gm-Message-State: AB4q+uF0nQBgPFctMMzsyLmlAUK8oYOSEuKyYYmKhjEUxRjbV1LLUrmz
	bYH+01+KGaH6TgTkmTSsa46Efhn3CEbi2EOxY4v53eq6yvPAa2RdQOPGwNmqTw==
X-Gm-Gg: AZFdTZcykebZxzmZy8/bSG9jqRZPKTe7+turQST2XgXdLVUYY2qoVvJDm8OghEXNy1Z
	38lCDQvAzyTY2kvNshS8i4iW2DwcquyOsrN250Pm/lkSF8T/zE24nsieiRRk2YqvGoJt8Txg+Lx
	n9uN8XR3IRFGPE2zBHFp3XEZaeUu+Fdmgyi5EeP7r1cilqGRKWDuOGH+fD/D8k8KKYeijt0cVyo
	iNUDeMWkZm1Ol1CdXE5gNfoW0eujTFt9XX1pZPsU+Bm1aE7jA5WqIguORYZHTCZz2PHhuarw6DK
	7fIHp10z+0Je4Ut+xJznRwlZ5Bya17HmGYwq1tUDRLmW9j2KkSH0AvrgS0iT8ztxfHjwTPXDP9q
	AVaEsU7AiL/e3wFcYJBdGRbYW4Mm/aQRHGXdojoDz7n4u8cho8tdvhF5d6O1jxUgvozmtBthDXJ
	83YlGLhuDbXJQdZ77hcxOjhcd+4K6093gJW0DujLWHrTmiaPAXGP9oajg3fFpmsoPxroag7ndd7
	u3nXKzZchZOr40xHtq3IIJ71BLNet1ZJCKZqfWtGcPGdoe3lcJL4NYDKeM8x2Ug6eTrI2wTbC7J
	+YfbsCCz7Ws=
X-Received: by 2002:a05:620a:1788:b0:949:6fd4:353b with SMTP id af79cd13be357-94d7c8acefemr156303485a.10.1797393220213;
        Tue, 15 Dec 2026 19:53:40 -0800 (PST)
Received: from [172.17.0.2] ([135.232.117.185])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f07df7asm93964285a.34.2026.12.15.19.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:53:39 -0800 (PST)
Message-ID: <6b220b43.1665fb6b.180395.8204@mx.google.com>
Date: Tue, 15 Dec 2026 19:53:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2211953831009204611=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: Bluetooth: btusb: Fix broken HFP over HCI data path for Intel 8087:0a2a
In-Reply-To: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2211953831009204611==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/bluetooth/btusb_main.c:523
error: drivers/bluetooth/btusb_main.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============2211953831009204611==--
