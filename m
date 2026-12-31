Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718252;
	b=sw08TJW/Uj7GYs2XcQPJAgBcjQuCUDGhgXPRtwNCt4eIhvLtf7c7N+QC6FchNxrVyxHh
	 AkFWbQCq5GQ4EiNkqQ86v2igpZzifMArfW/Zd4P2SdxWu1zy151TCYgaMCM502y/8Yb8H
	 Zu+kYqcqtZuPJEDvi+vyt91H3fE7hPQMSYxRFRucYGtOAJ9+R92eThGSRiRNEpMTtDubr
	 Kf+7C+etf3AH3rX+IrRfLtCoWlCHRbMok1bGHiHh6uhkepQK51eI+k7F26MYn0Sq6WCGm
	 P2QEYfsca/lYKlZzkH9K1x+k0tI8sUCOH1HDcm1nzwC4+ouwugkm3xpnZIbgfSEJ/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=K4hIN3kTY3KzTZi9GzdRVzW+b+zZxYPoMajFAchQg4M=;
	b=tO4+d/Pn47SYQOHG25fjUIUy66JENJ4VeyN9FMMEds17eiP4WZZrrKRuqzCRH11zB+bu
	 nX/Zn7RTb2vI8nrvxIqcVsb4xxuwhsR7OlTouCwGieCNmbix3/Zojsjy00cRAzjlZFtqu
	 w8/i3I69MV7yhbM9u5i/US/7tc6fj57Rxn/WwJPZoI5/ZqwDNeuOhj3l8b0lMf3JCHSms
	 sXM+56iCF6aLvlyyJom4tz5erZPDHctBn1CODwGrh5GFR1W+cpXpM4sQIGZ22R/dcOH7b
	 lMq3IwWR7dehj0xxpahUYXY0AkCVDY+I7XgRYlm7Xdq2ox+Yf1S04mzyx1E4rWCoe5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZUIh1tW;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D491606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 11:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D491606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZUIh1tW
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-513bdb69fa2so5428058fac.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 03:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798718251; x=1799323051; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K4hIN3kTY3KzTZi9GzdRVzW+b+zZxYPoMajFAchQg4M=;
        b=IZUIh1tWOC6UCbuUcodIxvZPvhQl7vRvN/gRLqDiu4kT2qPpqs8uuxikhWPKp3VcGw
         UhPdb2s0tQOYrYMZuQWUOL0QLqQV79BaWKswxeZ7u+FFgb5b+6IWqkp2lfqDDIXsxdig
         bnNL6yKUgdoZqn6JCcmnscO22DsrMlFsvy5jQFOLBy+rNkORAxW2aTItrAZuW0z6RsWX
         26AfJKcnYMgpiO3aMrky1HrS2stelNzOrQydZEVvUS8JFgNN7FLk4hU0Gn8xDQPjnkLm
         mu7fyPPW2qWLqQsAMpfek2ZoukF0mL9MH7JMubhpmmUZ2xaRc3U9cp3JN/xUbxF+Q7sX
         LQSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798718251; x=1799323051;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K4hIN3kTY3KzTZi9GzdRVzW+b+zZxYPoMajFAchQg4M=;
        b=oNGTA1dCh5BuNnHAxcC++wkQ7Ft+fvL099bM1KBxX1hVr4lPioNNPrDzgxomD39k58
         Ff4sNHL4OoWfwYiLnX4JzKBFE9bw5Gn89TSUJxJn2z/690qW15oD9IrzG3r9qvOrV3nA
         vI+q8oLTLsUDq1Nj0jMdulh50oMaRusiZqCvFnigfaDTOzN6CiBW9gGmHLfYyyIIOnzt
         whKDQ6cZmmsxDp9myZD9oWsDYjQxXbGLhl1adouEDyIt6LxSsMU8q1S4JioJCH0YCNug
         FDZzXPyTyDvLelaC0WGr9Uqdj7Su0ptEgtmt2acxguWByxRVNMzA2qIKZKiVCrK9Yuuv
         F7pg==
X-Gm-Message-State: AB4q+uELoYKBLnhBJaIJ6Ve6w1VtdU554d71SI04FTLn3prLuPkrjw9H
	WhxIqPRessN1ZIHo54O6xltg2tmy7Z1rLw/jIw+nh/s41Ej7dtMD5IcLzTLmqw==
X-Gm-Gg: AZFdTZeiNMm2fht7nnoU7D06QJsYFGZHT3Ap9t05SXyIi3SSNwdS5lDojw3R+4SQNlu
	DjJmRzvsSlATzbr9bpxzWVqTf69EvLKKgDMu07MrVsdStt+fi+cDsC22e0jug3UofvvJLkrceN+
	f+HpUwowe59TTtgWy7Gn6Yzn0oUb0b5NJnkzzaAYS6k+MRiJc21CxasrsiUdNVvnd+pUw1ze7D5
	ZblufKG/Db3YPqCDzPhxiTFmQC6CT8If7StzTxSknviMPy2ogHzM/CJZkafOn5FOa4m8mHRypWi
	v71GDw5Vw4D0JbDKT1C3ptwFnEKsTwiOlMWtUHDGO/DChWu3C07K9tL6FL+pR5mHkSU/tVfz7uS
	sszoau2xyKUEQttcgyC3ZenBxXBdbfBITrfN8z7oG/ssCxtMne1H0OL2PU1SBzavdRQY0zFrr0Q
	8Yyf7qjlzagGlMespgMqsdpl4vsFNdHECChZECUfhqksW1NvJsNNkQEszhSHlM19g2dde0Ny5pe
	xZlsvrPXdN1sh7yE7Q97XfgnnC/ImixcPjVBgc/A5POlEDmLMokj1p0059g5v5/2tVFtXkeWdZR
	V1g8Yumh4A==
X-Received: by 2002:a05:6870:4149:b0:518:c0d6:e46d with SMTP id 586e51a60fabf-51a781cf5a4mr23988812fac.41.1798718251345;
        Thu, 31 Dec 2026 03:57:31 -0800 (PST)
Received: from [172.17.0.2] ([20.125.230.124])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5159a1fa9aasm27936936fac.12.2026.12.31.03.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:57:30 -0800 (PST)
Message-ID: <6b36432a.dba21f9a.75325.b2be@mx.google.com>
Date: Thu, 31 Dec 2026 03:57:30 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4638888698979885605=="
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
To: linux-bluetooth@vger.kernel.org, junlin_0118@163.com
Subject: RE: [net] Bluetooth: hci_sync: order req_rsp and req_result before req_status
In-Reply-To: <20261231094833.2932921-1-junlin_0118@163.com>
References: <20261231094833.2932921-1-junlin_0118@163.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4638888698979885605==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: net/bluetooth/hci_sync.c:28
error: net/bluetooth/hci_sync.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============4638888698979885605==--
