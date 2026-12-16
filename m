Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448437;
	b=zY23bPf9RUWdQLHCHj3a+6K2u1PLQ8jkXezcnSItU+G++DW6nODJrY7yN3fqWUuG3zWC
	 AAHjebQzhFY3k0nlCC7GbN/BQpjcjT4Pg2K5bygYp+vl0UR7QKngjN3nv4hqwTSMBgTTU
	 /e3kjcYYPu1EmA89yETitH+EOczZJjiHn51gFSd6M22wXIGihFvRqT42qe0hcTxYvvssj
	 042szRGMYM6bKlQWLImpd7t5YXLlwiS+e9cu9VrNr13tBdvirKqd6y9o11wR2ty2RkqYo
	 5aClEW2UE1bIGnbm+bO9kBvrlm0JgDNpIKf0M4O72CvIvMG565q8ij7K6uIE5BGfjqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HGvL0CRDq95WnSHGDzgVH576fD5KxDgT06NGiKMyp9k=;
	b=FB+b0FIMyflne/eFwk9Eatvy6K1qmIb+UjeFj84EOoj/unjbiTdBce3yE36znd9Tt/yb
	 9D4yPeOzaggb+/4LeEC6kXu7HIRFTvtyvX5HWi9tT+deXCbKcuvkmkp7jQvP/jKk8zSON
	 rFbzexNgVDtHAdUgBO0uwH8TAqdXoAb1pLh/U44fL2jxHKVnh2kHFlo0JMbzHwfPPefJR
	 wSv1B14LntLybwXMEPIVgUkTgPqXQquCFtCAo+zwT4qlPVKMt/W0rykp8jRaGZnIBGikT
	 +alDhcH1LJnm1kOfSE/t7gz/zESATYDLUYboE/Kmv/wxItAh9GbpC+29bO2ICpQnrCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5VqcSWt;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462CB606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 19:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 462CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5VqcSWt
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-865799869e1so1644102a34.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 11:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448436; x=1798053236; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HGvL0CRDq95WnSHGDzgVH576fD5KxDgT06NGiKMyp9k=;
        b=B5VqcSWtzE9RHMwS25sKQ/m6W8ZD8P51GUY4lE8NUqFzKvreY4DykLaaGd8oynJqT9
         JxfPBmTOPgVLe7tWSypGIZ7GeKh0yzEVdSMaBlVXVNT5mCEtFHAL7GVzjGNz2etzVB/b
         BQfoQt3y69TvpT69mFZ+ZFWSFUXWdmwP7ICcZW5bbE7jDjvp8fhwxFb+piem77S9OU0v
         M1tM2+td6zKAaPrFmhgczG4wCWQEs9LKBVclcW6DjwSaqDacwlKbSuzJ1fit0vXKem6d
         ZCE/dCcRN37Rz8et3ZKUqPkZ1+poI2rqkkAkfKwEI8ImdVV1La+xpp2n+9ZtZBrBKin/
         VHdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448436; x=1798053236;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HGvL0CRDq95WnSHGDzgVH576fD5KxDgT06NGiKMyp9k=;
        b=0gnfdK08PNWSY/2kah1SF/z6A4CxhJw0R3TZajSHiiyNrc0+Q+9nCPCjWrHjqItHh3
         bL/8rcdZ5NAZjIj8DbkVEbegE3WF5K+UcP6sWU0aGE86fXnuUt/BgUE+CG4nEQk6XzF/
         d2Dr/BN+QXmFZ/95Iqz00Mr/pahBZHcW+7ZzoIeq1MVLMEoRg4BW2tKwIdSMnihTxnMr
         AFf3jEvDV6rXRXJLf7GSGyVvh/xdp0PdD550+W1SO+FGUWfRF66DfLNZmfWucHGZWih/
         EcQRaySRvYqXFSbw/sGfQJViBop+DXBoTRItQ2Whw3QpjcZDGr71ZPJpOXndp1N+h0yw
         bJfw==
X-Gm-Message-State: AB4q+uGIPY/oNYdbkC5puPn9FaTy9vPl57pRuh1H0V9ytnId4/3fozkX
	Qjfhrec+oLSsKUQ350764TwJ2hr+JEJ4oQ9C60iS7OQjNoXLK5WWAS5rAyX6ur+S
X-Gm-Gg: AZFdTZc1jMtJJE7MfEcBRPzXl8tFMBCjOM3SYHEHmANBJQenNzQ3gWXS4KRzuQf0cY4
	0elsr/rwwYTjhO7FCBO43yid2R77+J9GyDqssoLUBdE727nUdXxB8oBDlaKsmh54YXN6rBFLrR4
	uDm8v/MVXlOpfuTccTWSaI8pu4XewS+mo5II36v//TizObXxnU9heDdGODH6WlDXBMl8KjSEZAW
	ENWlqgPr/AZ4xWvEhpdiI8egiyF/5DKTBHrVYty8X1RejSG/K1NS8RzogKOq5ROJDLeyAIV+X4J
	wqxkdDfxfoHHiLdYAJ82d7BjlLJMJAqVPq9wpX3pZurnepzzcwXV8+/plNtpolDghjyrOwOumIY
	HAvcH3PbCmHP25Mk9+rIc3r6Vo41NAwy/JTBaKWeJSQfXzWP//epzeNLpXw8bNGA8e8ZYvUz95T
	kGD0WJsO3uEGGq4tY7GjRdYfCRsLIhaDETl+6z8ojc5rMzlv8oxDNYLxhsC/1rgYU/DuXVCj9Eo
	i0EaN0D7C5xJi3o9vpU86Quq0iwbvuBBoH0q43DL1XmBsR2iuZtEb2fdQW5Pdr/KFSp3YSdx90K
	XpB6r80YepogeQbq/dDjM/iuL7AJPA==
X-Received: by 2002:a05:6830:4c07:b0:866:1217:169c with SMTP id 46e09a7af769-8661cf0a703mr2629560a34.5.1797448436090;
        Wed, 16 Dec 2026 11:13:56 -0800 (PST)
Received: from [172.17.0.2] ([23.102.134.86])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm6559329a34.23.2026.12.16.11.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:13:55 -0800 (PST)
Message-ID: <6b22e2f3.98a28ad6.41294.585f@mx.google.com>
Date: Wed, 16 Dec 2026 11:13:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============9118496684937488025=="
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
To: linux-bluetooth@vger.kernel.org, asbjorn@hanafjedle.net
Subject: RE: avrcp: Target fixes seen with a car
In-Reply-To: <20261216133824.4013567-2-asbjorn@hanafjedle.net>
References: <20261216133824.4013567-2-asbjorn@hanafjedle.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============9118496684937488025==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245466/

---Test result---

Test Summary:
CheckPatch                    PASS      0.73 seconds
GitLint                       PASS      0.50 seconds
BuildEll                      PASS      15.93 seconds
BluezMake                     PASS      230.96 seconds
MakeCheck                     PASS      2.70 seconds
MakeDistcheck                 PASS      117.59 seconds
CheckValgrind                 PASS      121.66 seconds
CheckSmatch                   PASS      235.31 seconds
bluezmakeextell               PASS      76.33 seconds
TestFunctional                PASS      1374.81 seconds
IncrementalBuild              PASS      237.47 seconds
ScanBuild                     PASS      896.65 seconds



https://github.com/bluez/bluez/pull/3058

---
Regards,
Linux Bluetooth


--===============9118496684937488025==--
