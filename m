Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636768;
	b=UhTyH+F6bY5M8htQAuSh+Dzokm6xP8HM10S4WUhiZNNOIr85E3kNg82VOb5aFc7IEvrv
	 Y263ZRX9t5pie+0oqM8bPYZ9QuNe5P0HF1zvqkg0CA34cj6D5oQG5L9ZU05k3J8LHjkFr
	 nNegMy5dCt3eVHs9jHKY4TBiKVUoQ+At2/fHqOOi3vqg1VYZCtTkV++ppNDTtxjdfOooz
	 AmiOYcKNAVXjOnmH4p0FDPZTOZwiAXO+zvyGkILzzfLVTEYMLBMzjACbs3VdcyqC4/HTQ
	 nlEEmbW/3am6878U8ZJcjVHsN/buTHqk+MP7gv1VSnBkbsc7c47PxgkF3kxkMkEs14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=1ZUrM+U9P63Crb/IE6Pyzon9SPIOx6SJ9GPRTXIZ4BU=;
	b=j+m0DZ2aOZ27HQTg46bC+ly8G5132iDWJcUrCZTC5Hckw9GzUZ8re+iapbpggNMUXJoG
	 ZyqY5XYQieqZyYsG28rVUlJZvau45pVITrcqJTetkHcoRnGokULW5ARtNFlz+wy/4I3oC
	 W7JnW03Psr5DBOK9HlBtsfkxCSiYz8fC0SIBakOtl4pVDKZFUB88klpNhhl37NJaDw2uY
	 UD2Y17Sgj8LI0+dG2UkA2RFm0f9ePsfVvUYbOWcgFEYfJGQRjstfV2UHcpW/6XGsmgj/p
	 oiSFJ5Vt8n1w8IaZDzHyNtj0jkdAFv7JCgTeQqoaUj17lw2wGw4Pg+Xogs7ZvF1shkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nmtS8o/K";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F75606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 23:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmtS8o/K
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8650c6922d4so950075a34.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 15:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797636767; x=1798241567; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1ZUrM+U9P63Crb/IE6Pyzon9SPIOx6SJ9GPRTXIZ4BU=;
        b=nmtS8o/K50dA1kxZLmq5vF1h/fCMnpu20mVRkgEoOyexKRT35uxXr21Ip7h22dIxeP
         2FaT0E6UT45CJRc60rF3nmXZfpb1klt1JN63aJ541SjK6zdGaPWRQcF6YfGIV4xTX9TY
         8Z7qJiu5gPr+1BpVstHAH9O2K4DkdS/T95WJF/yX/gA/tEjdncJOKGudPtCEzhJRHgus
         zFnAUypIqN2U+YcdwrDlvluVLfj4UFr7FmcbrKSJmBWENd1uSuTN5jXpFIwD+HF98zhN
         w0mLsLMLB6TyThxqCSrboa6Wp3durvgaEFXc296iq55uNx0KvUwwbxvhHTiEEfFQ12aO
         btkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636767; x=1798241567;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1ZUrM+U9P63Crb/IE6Pyzon9SPIOx6SJ9GPRTXIZ4BU=;
        b=yxyGBqRUmA7tbcrcS5Fte4+34naovWndemF9rUfRmwnZmm6cwyPCUVCM0aEd2625Sk
         Vh4tzn3H/iPLPLaeZzJ3ieWjtFzE39Mxtar6sZvFjei+3uL0Qj5DTmFZItw4OJBnEGNy
         hl2UQX/3f4h2uJTuJmPOpcivV/wHW9RBCwHjU1qMb/g6rlNfehPzMNcmHQROuxpzu6VM
         VI40Us2G9ktoFecYYF6ad3t1YcVcfJEhCKFIBvQtgDq1Zb+2RsIfG6qX66LxfU0lIUMc
         sGi6tLdDYWIBQAMX92cdTSzYsYKDX3FaQ8lxXZpC/ncLlFIlHQJ/XQvioW6ZwpVRVgE1
         +gXw==
X-Gm-Message-State: AB4q+uG8lxp9WdsjFzOSUZP+3heoHyGAfxbLxJvCWE9W2yR3JiOnofAY
	GuxNIWSKf9PT+6Zp79FWoBKmon42kYM5S3ewkUtFilUihFzvurrHLM2GGT4ooA==
X-Gm-Gg: AZFdTZfG+eWvE/vu2zupu+pA35ypLAvayKn7L0c2+I0HK6gdWMZasssToQ+a/fFcVyx
	/EOzXw312uT/5VMSagBv9nPtMibXDWIlvyEDXEQ/sEeUj+bn5dWkNgKbX2sn1TgNM+9DjwOSbSP
	CZlhwiX0C+F6FGQz4juMOB3b0GytRZ7uWFd4Zm3qxiDJmDeClJNfKH4HBEGXNRGRC5K/UCoY8++
	rVoIEBNjuhNezad6Rv+AQ8S2rvFHDwK9phXJlRBUTBiVoNa8W+aQVJiNM7gHwbWKvKJ09yrRen0
	9w3ccZvoNgcVrlAZUx43b4mk0t0M+R+pDn1zitL/LyQLZTc9uY60GRcF14zwnjj2bdaeRUGU/Qb
	qw70OyUhDB8cREuv99FRtnVzww8X2EPyHxvfyIaGCC4nksyFidapryzZl4PxXThGW8jZLRDFccK
	AyW/0W3ZzkVJJKjXoprdC6ShjiH7JxE5MoTDB+wpNMBeTNtTMWCjmeIFn+0wWxbIDA76U5/+0W0
	+NLhhhi6g5DPf8LWTUrncXcte89kckx6vQv1QNx//e4AkbqejqmUBNAV+u/Nf4rxJ66TQJDB2sy
	iK8ZTyy8P7ZLU+/DHGTUGRSEvvFS+waf
X-Received: by 2002:a05:6830:4411:b0:861:69b7:9a2e with SMTP id 46e09a7af769-8664ba5ea96mr189415a34.10.1797636766853;
        Fri, 18 Dec 2026 15:32:46 -0800 (PST)
Received: from [172.17.0.2] ([135.119.23.212])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm13170011a34.10.2026.12.18.15.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:32:46 -0800 (PST)
Message-ID: <6b25c29e.d47d8cbc.7652f.8ba4@mx.google.com>
Date: Fri, 18 Dec 2026 15:32:46 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3406878761532237519=="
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
To: linux-bluetooth@vger.kernel.org, christian.sagstetter@gmail.com
Subject: RE: net: Typed peek and pull of linear skb headers
In-Reply-To: <20261218201927.1956829-2-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-2-christian.sagstetter@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3406878761532237519==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: net/core/net_test.c:1928
error: net/core/net_test.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============3406878761532237519==--
