Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428745;
	b=JTdblDpAExqPI5BHDmkFq7bpnk841V8kxMwPmU5ZeGvb0U5np4ATnARsAK3vHKGjCpqN
	 4BTlL4iVkeF96xLInhYlrnZwGHNOwvW6eFtTSR74a5oudyl4f6mDd/GprTSvoRimDF/JK
	 UfmWAlzHhkP7BrRz9QQuolOA80XRHnczXjOGs15qLyCSsqanBkyjuAagZf1aZ41bFxHsA
	 7B0j98G6aRroO2RS11pzaPZAP1MDE0qth8osJeR/jDilPKrMsVh/dMaojAwRwchrn67Hn
	 29T1VXaVPKAgzenWTdiihj4ai9ZJxG9rYWY4dJf7gJHabWQ9/QJOr3tEK/1hJ7XHsXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=FwHQaIUpc2kgN1Zj6vtSBqV4z8PXm8vHRiu+y5/Fydg=;
	b=VpbbhDIFgWH1jwPEvNhV8gE0Pb2/EFDs69AeUvdF3fNrFHLvj++mJPeNUr7Hz/B/TdqN
	 IgZp0k0krPrz8RXOog2mCkc4qQZ5PXNixwtw8ETzXPUVmxePWP/1I34fisspm2wAK9hf0
	 Q+BeuiET4GxtIE1CxeOEKYzEv7JTeeE+ccGu0hYet50La5boOKmJ9Jg7aNPOhUwEvnGo6
	 PxCNysQINaBLz/OJAeOi8P9pD07zyZPX+DZT3gshXV0X5frBQof7h8Ykr8V3p6pLb7iAe
	 1urj7cAym2dCM2ntykEQu089FdBYmYp4uoJNe6TuKhquebHCq7eYTdRuMPIyltyMy4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1Ymz7LX;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533A6606A32C
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 23:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1Ymz7LX
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71bf012f440so894146eaf.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 15:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428744; x=1797033544; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FwHQaIUpc2kgN1Zj6vtSBqV4z8PXm8vHRiu+y5/Fydg=;
        b=B1Ymz7LXTiE351FmqBraZ8tXZC3Pk46GN9Zv0BFIm3zjLqnzsmksZPKS+gmgf3s9PQ
         dqKM5GjM54KDDMvzn1WewPo6R/Y9kiFxva2f3lC+yWe1zq29lRtZQ76gOrwH+bYNrYwN
         dKqAVciLUjqPSndIIcxRJ8gSBvLqTTXxmnQAVu5cT05P2eQuvXIUMHr44sM6TLfflGQ6
         Deer1V88DExNhaFP9MYxi9IYor2W5+JX9PkxtORwUODAF9FiTHKbUU2uaOjWs9CWO12A
         Vy/fZ16hi9S2dTZPQoNcWcWPa2A5MY5mmq8yK2Aa6GoFNQR4M1btJiCXB7Eqeh0SROo4
         IADA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428744; x=1797033544;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FwHQaIUpc2kgN1Zj6vtSBqV4z8PXm8vHRiu+y5/Fydg=;
        b=geZ2DQBqws6KHhtsCtc5tLsVwRPie4x0PczYBJSMwrWyOies5XTCK0PIRL5x0D0pBr
         ZhwDmAKhIIV1ajg00zn6TVVlz62G+5RJebDgbUxnNb2nuBXw4FDlI6OPIyD2NHF+6z83
         0O6xOvSsY0O6z5weA/KXNITyFtj4akboq79Mrtb7Ig27SooP3DkUkpnLLxqwgGQgGdvI
         7PbuJONZBbyEvfC0SBb2HHBU7itAy6dOHWnOUHrSBTFsyk97wo0/yGYFStgZRZuyoWZC
         koQ3M3ZQuLQz6swx8CmvlMDEzz5AzAR0GuXb56/W+/CMGXNM8xd0YYEsHFuGdb2FR28D
         df+Q==
X-Gm-Message-State: APuU4Z+uxVDdFQwoD5f7pp6XcYt1EzihL+vtKFn0YxCFbx0yhrkNHpv5
	LZCXSc+1qQqVW7iSEECfEkGE1CbG/jPJCX6NBCsbZ5R48rTaKXATMdZWCc5WhYiZ
X-Gm-Gg: AZFdTZcmmcJB9Rqo5RxU3imnYuY8PqVjwHITdqVshhZUrtRKagy+2HdOtOTuPNzWscW
	f39aHbKzs6PCP03yErVpxQBoEINbWIFOwSPcB7OGTgpgz1e4HJfdivfBkwEU5WOJiw2+g2MlEzN
	7RU1xtJbWYQEhcF6H71Qx5WuMGORJ05sWhXLYpzs5F3BQHiwLhxO9MEuBIq5a0rSAiqFNnRP0vD
	/06X8mHqIVwAYMXoFxGhvuJMYTue4Toj58DmqjvOzRKNL3ao9nB+YTXUqRlR1kswuFZJ8OG93tN
	nb4+LoHsNS+wzcBxX3/SwVMRpzKTz5lCuvZY2bD1DnZ7XfK7sJV2vslq4t7LRp4pIxgzim3Ls06
	Y2wHyLfmkNiah9BTYBVIKlyFrlcTVFQ5Mz4AhxmvfG3aQM+Mqw6YOny1vF4nFGnwCzmshvJOdlu
	aez4V+LGJrLlAjLhNqhzZ37vfK+24VBJbd6eSzEFDazDMLZ/LM6dbPgwRlQGPgX1T8yuWCw2VsG
	PbVdext9Psq01MB+p/JkH42GEjQf/aPV38gkgjycBuCgrYHb+uXnppWC0W9Skwd
X-Received: by 2002:a05:6820:221a:b0:71b:b200:2695 with SMTP id 006d021491bc7-71bf20700fdmr3333206eaf.18.1796428744267;
        Fri, 04 Dec 2026 15:59:04 -0800 (PST)
Received: from [172.17.0.2] ([135.119.119.96])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef128e7fsm3606499eaf.9.2026.12.04.15.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:59:03 -0800 (PST)
Message-ID: <6b1353c7.b25cc878.162526.ecb9@mx.google.com>
Date: Fri, 04 Dec 2026 15:59:03 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3337375470282061142=="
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
To: linux-bluetooth@vger.kernel.org, weihong.guan@gmail.com
Subject: RE: [BlueZ] device: Set Address Resolution on bonded devices
In-Reply-To: <20261204164201.865006-1-weihong.guan@gmail.com>
References: <20261204164201.865006-1-weihong.guan@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3337375470282061142==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232254/

---Test result---

Test Summary:
CheckPatch                    PASS      0.39 seconds
GitLint                       PASS      0.25 seconds
BuildEll                      PASS      13.70 seconds
BluezMake                     PASS      202.27 seconds
CheckSmatch                   PASS      185.65 seconds
bluezmakeextell               PASS      66.37 seconds
TestFunctional                PASS      924.04 seconds
IncrementalBuild              PASS      201.98 seconds
ScanBuild                     PASS      681.11 seconds



https://github.com/bluez/bluez/pull/2983

---
Regards,
Linux Bluetooth


--===============3337375470282061142==--
