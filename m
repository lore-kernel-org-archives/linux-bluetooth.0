Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618068;
	b=K+cxdCxhADjiYHhO9/LQiJzGzwc14nTMFj2FCHDLtQ2miKajr47QgjBaYQEPIEFlZKfB
	 evDI0xl2X5BI5SrII6K/1Z3sse577i5Cacc/wCTTj9e6bqhp+vrPXlKkPCgRxm95uuZen
	 wrKLzIa2ZQGrqBwntkGCWmKdv+0pGy1bCmh6XQVq39FH8gelVkjI/qiwmVUS3BMaL647e
	 2fvxy2LRbemUhHa1NSQ4Z7GJY0ePy4dHjdgdZPMLTuQNSpeP4cWWRZ2kWX6zz9DOL0Mpe
	 JAtv36t3eNlKFT2gXzP0+K4K+yCk7Fz5JYmJWFDQoKFbJC6FVZ4zWuhBjcvuPxmWH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=6r6jsQMk7sGKpvqin7dDAIUjbnm3zuKtkVa51ekvjS0=;
	b=DjXKjIV/re2SHtMAEBHRUgh5Mr5s+I6fvyq7qCcIj36n4CAFsk9BQnSmDRJAPEjL56jA
	 rGoUHWAmPfBMQv+2kNZTE60xcaxWBNYgGDJAg1PBoLRWGYtyTNl3+sAHdIYYnhFDO3t55
	 /AZBuZNh+ny27ClTpo1nSY5o1tNW//2XOoIzKjMSHmeWkeG0wiY23A4hovbbLUc7Vfq3o
	 bIm8xofj/ukbjb69ked9db5O68d8pLdoUc3aBQnpVqlwlqB3kPs1iqJgWlzGrKZH8enyl
	 XJHLpfcJbs+NkpeDf/R+DfYpTOZ/oxvwK51xyqXEXCD98mQZnSqdJTST8u0Ff56iycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7lk3ZYl;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579B6606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7lk3ZYl
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1013969b3a.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797618068; x=1798222868; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6r6jsQMk7sGKpvqin7dDAIUjbnm3zuKtkVa51ekvjS0=;
        b=c7lk3ZYlczNikVKcp6KiqukdYzvvEdmNObJ0hdq7VvwhcljjY8QiYx6pgBWWyDyCLQ
         6y6vGcj6Httan2pzsY5oMtIDxwQmlTJSbwUXbNZCBRXKKaDw9kKEJM6t5DqWNCjmcD5z
         XIuluGSRiCllVgdBCPB1F6BalGUoG3iatDthybtZECuA94DluHf2BMprCvuBjFTR2Azt
         VS9hZ8ruw2B+oZUUjJa8di+OSPeES/QZJCHKzBhNJQ/We5bMx2MX0t7XEz9IfEdgOr/Z
         BHQxLUEsrQwP5lIpofF+/eGDQSd4y4JmUGi8arM/3eIM+ZrJilYhpuMwLzuL9TQMoOzh
         wu1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618068; x=1798222868;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6r6jsQMk7sGKpvqin7dDAIUjbnm3zuKtkVa51ekvjS0=;
        b=VLwS/EVnL8vlWo8NWc+PgO0VSLR/g/TA8QMSORaomb//DVfBI1/qdhP2G5Vd3z3ab/
         PLnJUFcWHWuk0BPOwad5JtAq4r3GS/HTj/uYpXH31PeymMylZVBHhCH8qqrDlrIZvD0+
         5SqVTjWVmdaADHl/ep56euraj2dh+R9sakipEuHwUr+tRlj0WFwI+Xt78ggvIFNKaWjv
         X8dU3xc6R+IIX7g2KFwrjT1CLvjFGw03hnBKrygcB74oq5nv/B6uZMJbVEj0pEKbW3ff
         ZaCWwpr9+9GOLFhhRYL+5iiYxJECKg1HKCCdZnR/KS2dBLnbzJgSO1fs3H1/XVhlBv1I
         ePjw==
X-Gm-Message-State: AB4q+uGN7dyflb9sCoHxVxBa8ne0CJGt51CoWQSskGzgNO+ABu04uxuO
	Jr4hQKQIxRB6eMKl+2fqj45s6gRVMBdMOYA7uj+zHnLCXp40fmId/HP9LtLoAQ==
X-Gm-Gg: AZFdTZfryvpxFqZKN8QqZwYb67aG/sPSju7nclm66DXco51HP184kWzG6OqSTC16CYb
	80oY5npEpF+XHv3EIDSFVCe4XJjrcscxWxoNnNMDpafT7sFjbJRMbrpGaq6dAUmrJH3hNgPciU4
	OOSyuTQO/QFRHWTkD69OGEQLVc46pEt7BGurDltfxYKEHytO9+KoWi+SGHkM70588TEBpA5iJ4N
	brP1VC8ada3ayc1DBdPsZfEQrElFBtOd93mTCYtI/8izRU5X3QBC9/m/0wmfNqSl5muEHi5FL8L
	F7mk88NU+0gXDcDw3FvOAG9B/sis+FQTCp9xOJ4/NFHFV4xr2ehDpkRfsS4QmVf/uZVTIk3aUYJ
	gDkEVVFQqRttSzMejfHufKgpsVf8RvpAnyk3vPLtHHtkJfO3K/+NRfRlok/O+0vzxXTBbAq1Ts/
	uVvcZ1ZaZKIG/S/eCcFok1fSBFg+DJj4IGCAzgOUU02JoGPxQAKJcBpVnohXo1HJ74P3UEoJt0D
	DbpBXFDLZ5PLqPhcGZxQdZnZtVjXjeFHLigL9HD4jfrwsgztNza/Ox4+Ds4oyx3CGLum1x5o/GP
	3T731g==
X-Received: by 2002:a05:6a00:1889:b0:898:e7e7:c0df with SMTP id d2e1a72fcca58-8f22c56e8f2mr2283787b3a.45.1797618067582;
        Fri, 18 Dec 2026 10:21:07 -0800 (PST)
Received: from [172.17.0.2] ([20.29.191.0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b180dsm11495529b3a.43.2026.12.18.10.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:21:07 -0800 (PST)
Message-ID: <6b257993.675075eb.2976ab.1cf0@mx.google.com>
Date: Fri, 18 Dec 2026 10:21:07 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6471721330811486278=="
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
Subject: RE: tools/test-runner: Add arm64 support with QEMU
In-Reply-To: <20261203-tr_arm64-v3-1-8677b013899a@oss.qualcomm.com>
References: <20261203-tr_arm64-v3-1-8677b013899a@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6471721330811486278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       tools/test-runner: Add arm64 support with QEMU
   Pull Request: https://github.com/bluez/bluez/pull/2970
   Created:      2026-12-03 17:00:51+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============6471721330811486278==--
