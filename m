Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320585;
	b=WwOUglGJdYzQpyXPd/9W5ZPXpLNu0jLF/M91l5g0Emb/dIEcrXSoLWT7HF4WL/icPY5h
	 N0t2AaXvw1F/EuJ84OdG8p18Xv2YEU66oH0C2+SdpuNj202IbpWzVfCCQqtEw84N+EQpF
	 jAm23y2h/5y2XQXU10lOTHf9rUX/7xmG43zkUe/d0QQtPw4G7dV19Yfn15VIE4k51wHA1
	 +Vv55623NF8YxdBVt0PnZ5lDA0i8ZUz2yRqKIpvXsr5kdwAESSr6D6WhVK4ZDXv/pUjw3
	 pXTX6usXkNuJr8E7Se7nrSLvEk9VAOvvvM9YkJEIiUnFS77/zUVffeAwgjAMSn8pfDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=hHPZxSPJS+xe6YLSQawJPnoLwJBLWgTSbSuBM8z7tEM=;
	b=UEcsRP46FFn0I2h95TBLUuMByn/ZJ049pqO6TeG6vf+0S8ggauf8LSQfpZRKQSshM15u
	 flmWBfRCRWXHgrFD/e3EwVv1r6OSauaVFaSWzyP++D8OrN0edHMJ0dpapd8BuEX9h4W4v
	 j4JQq/vTguvFR2kbioe3qPYQtWAdqVNs1kMT9G/6/AKaGrKCT5C02P4Ka4OdhgLM9pBGQ
	 AEw+VI68HvrbDDIFQ9Ju5IOA5sBm9SPBn6dDmiiI4VDViQN90xK0fZdnUaPAskgaf9267
	 EqQ+8z4YzW7wZvUgIROx4ES0j97W3EN6x4/meATfgetRN4hCsd86qmy2XAYX9r6OxRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2tP4LkS;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D99A606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D99A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2tP4LkS
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso43468fac.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 09:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320584; x=1796925384; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hHPZxSPJS+xe6YLSQawJPnoLwJBLWgTSbSuBM8z7tEM=;
        b=b2tP4LkSRKMol6WuDyjzkrrcBH86g2mPGFd85SdbvH1XanMDcgvgIS2FTei6p8G/6o
         4lfceL3Qy0OMVLhGm0NU2FO3Gfozs2ccBsN3+zrAVWj0FmK2GsidJOiEUJJHIym4CwWC
         7vNP0KzhWhICmaFvErvxf/Tgd+fRGBvkM/A2QVzFMcEus5Met3qGQQkUiqssjZAwD4CE
         cIJOXBcYTVGoWVDo9futCsKWXScNMM8CdxFAf91UgyamG26scqJSPrh5C3diPfGRwt4A
         31NelMVWwbI+PtbemFX9ZjxM3nn2zWm0gzSxyfi5WhVOwby0CKtCcpLs/NZceh81+2zP
         efFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320584; x=1796925384;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hHPZxSPJS+xe6YLSQawJPnoLwJBLWgTSbSuBM8z7tEM=;
        b=c0J06neawEBb9RH+DxxuW84F4CeX2ZEnspcN8L1TQMlie+SqI/fraupXBJ3UCR5jtm
         UJfU1XTAbb2eeAjt4+WidnneuH6kWEZLmMp7CFiAWGyFRFc0dIU7TMGWi5Qkg/6IMs4V
         3oESb9GDZ2w1QJI4VmHor6dqCj2H0cV2xoFYB//k4WbNl9lN094SIQ7zo4XafpeT8hae
         3yUqzScdauhqbDZI4L5rYKym/6htvBTeiZ3trr3aV/32rULAtwd6/Tu0mSdD3Ybll/4U
         xKNuLY7mESJC6l2qgz2mEfrhCeqlHhWwm9M3wtB3d2sH9wzDAhzkHgmgwNC4DmZGoTF9
         vcMQ==
X-Gm-Message-State: APuU4Z8wSpZHgw2SqbYRlp6GimG0z9zCUkdGDXoQPcg7iZhiJF6E0f92
	4OEjxAPhaiZSOSY7x97C5l1U0Im4ECJHNxHXMG4gmx0gEdv3a91EfCAYLSpSAw==
X-Gm-Gg: AZFdTZddOS5X89OiKzGaQmj0iOw0ZvqMKP+i0f93IQqrwMGTQbxBtYLXNiA4Od4w2R2
	ngFu5OFBv9En4e+wVjSlBNZCtAO6Q4I0Aj95Wpa6ZsKQZtf5+are0leRX0Ig8DpOxRDhSrBLUz/
	Xw5pi7NID133sCsrPKULmc3DwtMdxz1QUirfnNvrPhA/gqDLygFtq3hBCds09E78gKHFb66yz0B
	PnmQhkoGK7k7EY3haDNyczjIXkMIi3jy9GAR0pOuLiMaMnD3oRDwuO5q0lwTgwtjAUYP0SS7lHG
	e/unV4JDI2hk3oebFf2/thQ12y5H4exT+0t1s56Lo3iQ4/5cTh3s9vvk5aVHRdRZC3Uh2DEqDix
	oZS67WHkjWQ3VLsc9R/cdpQS0msQ+VIMwKQOKLfv/PLhKff/xmHfN+04NLLeCEBM7wjDVhyfIlb
	8xF1ckEiMKr3WrY5EzPnMo7mldARTILDJlqqDMjb9oVVA3Hd9p93bfkeXeHFE5+A00oxOaW/PzE
	uO4Dd2l1wX9vrP8EtSbiT6Ih2hDg2tuAynnH21pJfVAwCuPqnJFhxTJOK9GM8I=
X-Received: by 2002:a05:6820:f015:b0:71a:df0d:ea24 with SMTP id 006d021491bc7-71b394f3a89mr40794113eaf.51.1796320584396;
        Thu, 03 Dec 2026 09:56:24 -0800 (PST)
Received: from [172.17.0.2] ([4.150.182.168])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f3964sm32334067a34.14.2026.12.03.09.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:56:23 -0800 (PST)
Message-ID: <6b11ad47.00e9c3a0.1194d1.72ae@mx.google.com>
Date: Thu, 03 Dec 2026 09:56:23 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8408948618768836499=="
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
To: linux-bluetooth@vger.kernel.org, seb.witt@googlemail.com
Subject: RE: Accept HoG Report Map longer than 512 octets
In-Reply-To: <20261203153408.31769-2-seb.witt@googlemail.com>
References: <20261203153408.31769-2-seb.witt@googlemail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8408948618768836499==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230797/

---Test result---

Test Summary:
CheckPatch                    PASS      2.39 seconds
GitLint                       PASS      1.57 seconds
BuildEll                      PASS      17.14 seconds
BluezMake                     PASS      238.18 seconds
MakeCheck                     PASS      13.92 seconds
MakeDistcheck                 PASS      121.12 seconds
CheckValgrind                 PASS      299.89 seconds
CheckSmatch                   WARNING   241.00 seconds
bluezmakeextell               PASS      78.82 seconds
TestFunctional                PASS      1022.73 seconds
IncrementalBuild              PASS      305.39 seconds
ScanBuild                     PASS      879.85 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/main.c: note: in included file (through src/device.h):


https://github.com/bluez/bluez/pull/2972

---
Regards,
Linux Bluetooth


--===============8408948618768836499==--
