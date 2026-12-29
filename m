Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548045;
	b=PvDeBSkkmMxsh5eQvrW+sCKBNUtl6qSRpgZi6KlAuWWJLpbUBjhabktsoxCrDn+6a33N
	 lH8PwXy943NIscQPGjWppQi4XlJmdqjKAAuckFPNjgymiKGYBTtIAOlrqNWxtejq2pB+U
	 97Ae0SpWszuFzAwPfKrDXRv+xwHofvSjq+xKgzU3bCEOTkU77jcDwCn3/JO9cQR476c6M
	 C985iKUN0jnUNmpYbo3qzPP24TwWUeRqcEHBNKelGGU0Cnll9MdjNtwmSgh147aZCxRqT
	 6zj+zRDFVsGleU/0eSIeHPllNqLUtMHQS4QO03KaVqXCcrOkRBbIbc+EWHt3w7LOt3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Lg5Q1OPCj1jb5c75sp+gx7TCHXHu5nIlnmy+oITMoG0=;
	b=AFYKIRe6o5APawO6kWlXBWc82l/7S0V5X2aZ9NY2zrqUNN7Ulw+dAquu+E8tZx+5Avv0
	 Q+xb6664AOaojWCZRR3fFJFVxswafYt1uaGK+acxDd7jSg0BRhQg9Q6KZYNrBSbNJQ+qy
	 jCgxnsKsByW6di7d92ovRRWaUQ0O+NmgVq+HGbjsi2gSeGtuzrHkFzvXvK59MxwBdAGxD
	 bGsmpl25DBJfhto2kz9eBbOTu8vQb6ZzevnUpMIoeBlcUVdioLi8tj4HrZdnLUp6UaihV
	 purVL0+eBW9HSgb8Qn3E/gK1SUiFuIvgRvztQ6e/TnnDJvmLuuqzvX+HOGbARtIzydw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feXqPlpP;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F987606A330
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F987606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feXqPlpP
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9264d6f5122so51646706d6.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 04:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548044; x=1799152844; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Lg5Q1OPCj1jb5c75sp+gx7TCHXHu5nIlnmy+oITMoG0=;
        b=feXqPlpPSPiyBoKU3w8D2EUeJBEybHeFpZDslHWSTAxWTrcL5xMHLX1K+AWRHMOku0
         7Fh9lj8IdqbH5aqEt472EsoV+0wQqsWcVosMbdk+yqV8ss9Q2HDyN4NvpEufA0IV5eJ8
         9VsrNvILi2fpDC1Mi9VHSnqyVZGYbi1+/nc4NtiDiLdQf804gRNgvYwaLyklf2Ijd5yT
         xebfLPe+abanfpRcA50yJtJveCSrY2Y+O9Pr8AvaeMwFLYZqTooWc9osZ8V38S8bFifU
         P+fDIr/WYSqopvm3mmxNsbH/IWS4fMd2Bxv6Qxjgni5My1oT93Bk2uSN/TtqZz22E+0Z
         tbYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548044; x=1799152844;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lg5Q1OPCj1jb5c75sp+gx7TCHXHu5nIlnmy+oITMoG0=;
        b=nyfZwlmHF3xW4ejHazOPXUgMPj3SSwtajPwunMvS3GNGBWyVfplSWoFOj3+Q4YhKpX
         X0gOhf+m1mBJz8Yv4tQxDU96ouFrm66gjA7jsFee8wRC5MuU5EHzGfEbHwCS96cj4do0
         vmELuydIcUFdW7BgM+R0WNFPQzUQE9ZTjIj2TuMceocfgClA4mq0rMgXFgEuZx/q953g
         xatEmDoIcfPVlGZCJT7/o4GvafiQyvpAMZkaP9iq13FoV8zVJKGRu1LPxIcYg/dAMwEW
         8UNgVSUwnndLEVhlshb1cwXrS4tihyOi5bFkyzB0tGE1uJNSiCIr0eNFVNbWFCpPQ7ek
         TzMg==
X-Gm-Message-State: AB4q+uH0A4lCPJkULbDv8h3QIsc+++dZ7Kb+ckjxcH5EbfbZF3tE2QwT
	JHsWmQLGmE8P9jEnBR0mwQcadP3rlFwc63QBSsNuxXtCErTlnJy+7aQKbawbZw==
X-Gm-Gg: AZFdTZdc/x2kMPNs1TPtXPXKt2G0/xGFdrt4Jg+TOtn0tQC59+aWLX+BQDkxTPwuVvA
	ry0G5nSlMMo4dnkCq3CZiwzGNEZJTC8UxHkoNpIx+daaFlO0fyX2ibK4OikIpXhVZuQM72xPFVn
	mS5YVIyPzCwfZwqaz0Pg1UBuJBpFUkTYi8XXDYpKZhjXekyvafs8xghJjMR+6WNLW1J50kWPv02
	zrzypIXWfURu6cylQ6bye7xf9hztJFnxY/fbe4dbzexfvszYHrVjJqJE/Xk/LjXOsOhbuvwnWhc
	GJRdFSW9eI6SiuV51RtnYeBEhS0YE/jAxKOXsINwEhFQ+NCLIityWSXJBFNWHAEPAfRmQRQ+iKk
	08Oi4a01vomqTSiI9wPh3avxszUV6JyC51VvGqsl9fM5Pjyv6Q/1OJ5/R0ZzgiOpsd/MHEWEM5d
	1UhYcwm42pnLHIFIukYTAfhv4m78y0zCzelBguXY2/yrJHiPG0+Apjp6b77LppOepuoeyH3ecM7
	6rNlsHXxXbOkG7ayWXLtswEpzhVVD9Soa6tpm7BCPCGYrNwmwNGcOfoV97z4mVNF+mdkqaAdIAO
	xgfm7fJbbA==
X-Received: by 2002:a05:6214:2127:b0:926:60e8:fc9 with SMTP id 6a1803df08f44-92660e81030mr258640136d6.33.1798548043904;
        Tue, 29 Dec 2026 04:40:43 -0800 (PST)
Received: from [172.17.0.2] ([172.208.59.173])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm256804676d6.25.2026.12.29.04.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:40:43 -0800 (PST)
Message-ID: <6b33aa4b.cc74012b.11dc75.5677@mx.google.com>
Date: Tue, 29 Dec 2026 04:40:43 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8507461000744717501=="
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
To: linux-bluetooth@vger.kernel.org, aleksandr@makunin.com
Subject: RE: [BlueZ,1/2] gobex: Fix crash on EOF in read_packet
In-Reply-To: <DNWYAO9YDNIK.3PKW1CWNS799S@postbox.yandexcloud.net>
References: <DNWYAO9YDNIK.3PKW1CWNS799S@postbox.yandexcloud.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8507461000744717501==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255867/

---Test result---

Test Summary:
CheckPatch                    PASS      1.07 seconds
GitLint                       PASS      0.69 seconds
BuildEll                      PASS      20.60 seconds
BluezMake                     PASS      313.45 seconds
MakeCheck                     PASS      14.77 seconds
MakeDistcheck                 PASS      148.40 seconds
CheckValgrind                 PASS      356.70 seconds
CheckSmatch                   PASS      322.23 seconds
bluezmakeextell               PASS      102.12 seconds
TestFunctional                PASS      1839.68 seconds
IncrementalBuild              PASS      317.11 seconds
ScanBuild                     PASS      1218.43 seconds



https://github.com/bluez/bluez/pull/3113

---
Regards,
Linux Bluetooth


--===============8507461000744717501==--
