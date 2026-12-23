Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061806;
	b=IWV8fj+vWQeaDuEobq6Cb7h65I2W1suieDXDf2vQHG4FaLU31l4NLavF6JYgrRnwmzCF
	 nQXaHy7rvvq1IBZ8TgY6BPJyYueH0lPiCySoTAtWAPSt8Lfa0WU4cfR+jQBTh/5iWE0jE
	 sWFoh4QkJWuWv1L7SKHWKETHiFK7WyHMjubEnoJ9rYWi3bg4jR8GuVMrGg4NhpCtv2TLZ
	 Ayy8QXUk+02ziJRSbmn5l+a4s9NcwN+cNRWfu8fB5+ZleRwTuxemPsKVknjxEwvHNoWTD
	 9s3zus9F1Jy0/69g5VBd1rBe/zhekHKdC1ulzznxbEnbFh6fj38xqxHQlb/g/qcCMLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=5vJbhIGovuKUIXbiGSO1blNjO4h1DSfv9TlA6OOGhWQ=;
	b=h+0cr8e6bp4X2AnwqusMOawgA3TJtrkF33m9dZei8Y1xDElWqjcwbi367t6mZhX6ALTS
	 V1tSnaw7S/HtejWbPHgjsoQi8Q7OmHNIjq9appr4rqsBhIvPEePpufiKN5IUwtpniToIS
	 V8fedDyRQ1wMFFCY3XdEAZ1DZwfvzV47EKWo7uJ5iZPAgRvwsQMS7Z5wudl4w10s46aNG
	 Sh2BvghgRWmBDnmXJqyifhnTSnESaelDDVwlj31x2CmIJRJ25rOtrPU6rtdcxViu1jFkA
	 0OlTwgifT+s9oMf+6hSGqlglKH0jiJ9rjJT14I0mSl7yo2pieaJK++cpI/BlMyJY7Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsXSrrSa;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FE1606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 21:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsXSrrSa
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-721a72788bcso774487eaf.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 13:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798061805; x=1798666605; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5vJbhIGovuKUIXbiGSO1blNjO4h1DSfv9TlA6OOGhWQ=;
        b=RsXSrrSaGaDyZ8Z9YA9h4Ig4eBPn3jwkcLyqCANrS8iQVUQEr5A+F1Kupxq4nwO+3T
         eK7z7zpZJDnUCBb1qTi+c+mNBPAWjd4fDhZoHKUz3biowwIu+DqryZSdFBpDHMKZILcm
         neY8867QdU4oTQnkEcmzkAKFezlEqGPBm3E+1gZTXiogbtspdCkrj1eRD5+8app4o8lQ
         t+obQC2QTn+iB89MiIgv5PPFG3Iyz1/Jnq4Fc+PZumDeQNFPFB4FwoFG2zeVsp8Yjo33
         g4uR0G2PDkh1sh/U+9smkYqvr7KqBSuuA1GhZi6jaiWPSMiyo1jZiv7QJQc9/W50z8kK
         uQ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798061805; x=1798666605;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5vJbhIGovuKUIXbiGSO1blNjO4h1DSfv9TlA6OOGhWQ=;
        b=P+ztDOM/JkThY3FV+bJFV4Oodwi1qcUGR1mICi9PSOcDtDP5ZOg/KqBJfNgPG458sO
         AO57GfL94pSxaO4A7ygHOgZMWSkh1z2pMwtr2+mZlexl0Dcg6ZQa3yCL3mKLtryHJS+8
         CYILv1dtopcabZ82VeCap43cynnwklAsB0H+V4CletmBN7Bdkgo3yK3rCeFKIUr4aLVU
         dWzCTjUpYVZ2leHM8/bZcplyp+dwFEYApSxe6AJZhsFiFI6JzSqbAkSGuNegnFyZ3+jR
         OzwoER+t4+Fjoi7ttE98zupklc5srC4yOnZdwoGJys22AVggZBiNj3iVeNPXrrBFMQju
         MbmQ==
X-Gm-Message-State: AB4q+uGW3yYW4GII9OP2FyLvRv8Np7EsoDO1hl6yOkbAB6uYGQeRreEy
	yUsQsXkhS+2P73URscE/sii+Kl9CJRKvxGCUCE0PwWr4HMzbm++FMLII7OyWWi2J
X-Gm-Gg: AZFdTZem8+GtlEy7FlKgOrN+KkxmOvKCmwYZNw3IlkbUIAaAUTZs8l2ZoNTs79SiSOu
	TJZwc3yCB8enRYYp7LbgIx9Z2mI5/jtG9NIipYXBk6iIdqF4LhpkuEOSvc/qFME3KvFdZpmgi7A
	PmaGisQ5qCaiIZwv4qhn+PdK4+DVT6bGBL/dRVzEpj/IPXyPVB/twcDFvuejTkR1LJnOXniaNbO
	yWxrMK+kDtBJ5cyeabX/PZ68qeeY5JPBhrINfxWkmLCnwVXykjRfxM2tKKcJerJVHfaLuci/2UZ
	UVo/tlbRKMb0ydiREwgJSOggrbC3IYq6NemguA1SF2Z29DjKQtJSADScL1PmzDTe9kS796RY1l4
	JYtPCC1yZ78pP8PblCIPUqst0+xAawOPzFuxkZzvfZAN+3671BFdCXRnwGNqV+WZHaKIMJ3uoSb
	iHrriOm7kHtHn0za39TL9YkqmuY3+2IXtSsQ980MQzimptx+bLEO3UAxIYLcPhkRovZYx6yI1iU
	wfC/gJLcFcgswTI+LYi2kCZ4p7u+jHB4dFRMjMMpcff7NRnx4wfRQuk0h3lfVskM4wD8rOeZNoG
	0bH2neW+UL+Y6wtr1ZaQ6/ldZj3W
X-Received: by 2002:a05:6820:8105:b0:71c:602d:16f9 with SMTP id 006d021491bc7-73ac8df12c4mr4974581eaf.86.1798061805139;
        Wed, 23 Dec 2026 13:36:45 -0800 (PST)
Received: from [172.17.0.2] ([20.84.158.52])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm15265960a34.6.2026.12.23.13.36.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:36:44 -0800 (PST)
Message-ID: <6b2c3eec.54bfc450.331a40.ba90@mx.google.com>
Date: Wed, 23 Dec 2026 13:36:44 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2312171248595600615=="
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
Subject: RE: [BlueZ,v5,1/2] device: Run reverse service discovery on the bonded bearer
In-Reply-To: <20261208135755.2128625-1-simon.mikuda@streamunlimited.com>
References: <20261208135755.2128625-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2312171248595600615==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v5,1/2] device: Run reverse service discovery on the bonded bearer
   Pull Request: https://github.com/bluez/bluez/pull/2999
   Created:      2026-12-08 20:40:20+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============2312171248595600615==--
