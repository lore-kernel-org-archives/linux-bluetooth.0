Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426346;
	b=aGcukqaDoylYP3+CKRlAXazTtaaA40hXl2sxIrY1uNgBRAUBllQLaxr3ttr/31opZW1S
	 hArH0StSu1Q5UFeOpRCCF/Riilo1gEGMhXZnjIvQZyMz2rzhL8F9kwb53+3TIQX2jxPsr
	 uBQWQV9qhPKh2oP8dYh9bHabdLCuS2uncETiAdU/jNAtfJmEkQDPbCsX1bsgICkjqavH/
	 NeJ23LUi3eHjPG/8ByJhSoexNYKGxi5VhhUsvsSvd67bZ8WB2Rm/FvPIfwDNU1+wY7y1i
	 U0YEQJeGvBIitSHqy0NlZqhyXHUeb7l/sl87bA4LXs5bVdpyAfaMVHRCquFWkSiOUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=lWFfyTDRxGCxtamuiZ8nJiyjd/sc/2lXmlYOeu33sZw=;
	b=y4hvZKjyMrlSTKG9YdOadgoqZDfeNDn669q5yd1dTDq5tOTB1Dxu8ngnzBzfdIb5j8B8
	 s5GR0xzea4TKo8gIPeTYeeBMuV1UzyUBnlfV1B1966eCfZVE8lQxdJyZ3S14zAdPjrHqM
	 AY3FkDiqDwBspdJbI9bAQIrOlJfiRHR3wZV/aCHNtGpAMFItlnCkwlc2tFyMQWwPe7Ck4
	 tkSKGtx/M2pgkEIXXgPr5m+P+pRpvEWJZiyw4+fsyWZ2x6FJkwjEnXMX5zPNyUce5IbT0
	 OHoKp3xzB7CC1B4S8W7UiOLeUU7uGK/tyTZKZXHvCSB9CcQJZczJWTFMJjTW38+ds3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7DIV+RY;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56669606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 23:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56669606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7DIV+RY
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86288992de5so1254669a34.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 15:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796426345; x=1797031145; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lWFfyTDRxGCxtamuiZ8nJiyjd/sc/2lXmlYOeu33sZw=;
        b=r7DIV+RYtOlqCxjr00YlK1vrI4jOwbXBawml/J40e4Ag3/uORykwA7z6mifik/Hq34
         H2c7M70YrzCCg0Exno2HUdsLFIuknmDCc14fCHRHOUQfCacnAs0Gjum5dt48KpUCiMpq
         RSkPCPv1Vu1EwpxSAnz9qQLOVftRz1CeJFgF43jgt/caqDdG6ReEDcOHd8dMjUOVIDql
         alkXI49Fcx2ylpokxJe1fMqg1g+AnuyZ9yUQ3tdglbX10TuIppi9XwR+sOtTEK0yuQUF
         kffFC2f7C7lOvP4gMrdRuwPqTwhZvR1AJn4VA6wlZAbW5ByLnDVv7kDT7tpBZT6QHu3T
         Ny6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426345; x=1797031145;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lWFfyTDRxGCxtamuiZ8nJiyjd/sc/2lXmlYOeu33sZw=;
        b=HZGWgK3XPupMD01Ir96ONkLxRuxqhM7XxPXJtkwDzPhjBBjjmfb4YR8fW0emawGRBx
         hLhoa5OfSGBGbisfMUvscIsTIGWIyHwQM2YeFunEAmPn0tOdGXOSAy/RaM5NNeV/Uh4t
         12jvZ1R4vCdZyK9rx7KESyFd3a+Bq+7pKbgby61CtqjB7Yh9YzW5ntjdeCJq5j/vk2pQ
         z8SQtfAFzo03zxWuWUlr81bOhifPPXbyFYLbUNmNBXI2IbhGlLyTkBxrdZP45Q4zW1/E
         VUIUwfyooj2SAtlK6qPtSsMSPEiz9jMYUFcdC1oqBS6rbC4zHazLGFcTNRpf5bKVqoPe
         5JvA==
X-Gm-Message-State: APuU4Z8wPR7NtZqDjudRgfAml7YLszG8I3k0wUCEHB7wOGwwWyW6YQZD
	fKYP6xrdR+NwWuKhlvSIw3Hu//SSvIX+WNnVWy3eRJM8rIuEgnWO7D0yBgmaew==
X-Gm-Gg: AZFdTZcRCk5T4Fe7CKYZ2G6+TtWLXIpQy6W7CXaCaPo4jXnQO6rjBMgtYOEc990x5lb
	0szksxEDn61A1JGwQaz5cq6FBby5UZN7CkT4NihrboNMRGuEgRis+OFpT+juG39OVeYrqbRoEea
	niUMdeiQ4Us/B4ulMgFCuSqxu+K1Cg4xlAB1avgUhbi7/m0EiS/ZBjcsjzI3/VqjIHEgDR2FQAI
	EmD5YZ0Ev9zYOXeAvlHGJyS20r0WWHGKA15p1LPCRU6QuiTy57ddqu8a+AN60aaM+DPSfQ/X8Zg
	gDSr9U4lIP86/l6f0JjBlMjNJ6R5sc+C5LaGlrIMH9R5RbXviBwyP+mGVYuuTIqV/5N9BD1SgmB
	ruEhjHkzjUnKgaihv7kK4kCDiiOx023VFF2eQo3D9rqA3ID5H2QvUpefpVSICRQq23oVK0xqJMt
	mngVX5r3l1FOMMvD9bOsyCQwVkAn2zqdZskhWl1xCLGayHAS8LCj+4yXu330zpNKjJMXDoHjVUf
	Uf/zMFzT7BPDPSZyxFbjVGNwbmUw6ji+qcF9UQhyAUs5qHJECjiphi2DW+J8wZ8SKtpbPO3U6XP
	i74wlI5v
X-Received: by 2002:a05:6830:2e11:b0:845:614b:eab9 with SMTP id 46e09a7af769-863ec0d5c94mr6508400a34.6.1796426345302;
        Fri, 04 Dec 2026 15:19:05 -0800 (PST)
Received: from [172.17.0.2] ([20.12.245.230])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f833092dsm3436446a34.19.2026.12.04.15.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:19:04 -0800 (PST)
Message-ID: <6b134a68.ed0b4dca.eec6f.ea05@mx.google.com>
Date: Fri, 04 Dec 2026 15:19:04 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0714331144037703480=="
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
Subject: RE: [bluez] tools/test-runner: Fix TESTHOME parsing for short paths
In-Reply-To: <20261119-fix_test_runner-v1-1-ddad300e86ed@oss.qualcomm.com>
References: <20261119-fix_test_runner-v1-1-ddad300e86ed@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0714331144037703480==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [bluez] tools/test-runner: Fix TESTHOME parsing for short paths
   Pull Request: https://github.com/bluez/bluez/pull/2851
   Created:      2026-11-19 17:45:38+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============0714331144037703480==--
