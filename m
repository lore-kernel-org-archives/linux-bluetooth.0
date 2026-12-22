Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939547;
	b=tSBAvDfmJStBzi93oT6p2gR6xpzlnn7t9m6VV+HPE49y7KIUsnnPuwarPA9A6hBR1p1y
	 2Wsxe4RtlKKFEaC28F/VXndaiARVPNW2k5ZNNL/tjsGPSuLPTdu4bt28jW2tePvF7jq3s
	 v4zzO1mM84fcfj00Ru8WGaL1YBe3QMqeCQXJOtE9Bs5c49ZZfiklo6805Ur72iPkHASBh
	 vLEMLAbN1/aAr7Fd8yGdhJAPgmp67y1DfJriqxXGDQEWOhes48xbWmHWaUeKXtgLsfKdJ
	 2N8dqLMvHCNoWtT25pm/SPBs+6rEe+bOvgDGv5HH5D2tqT2GIwndHCr4FANrn5EMrQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=WN03Ycwub86Zwmfw6TRqtHJAzguspiDv1aUq2NVOtEE=;
	b=LGvvE7ydUWI3p0vPEpIE48rLzLCSQ0phbzzLDyqsWYN7d+vWWtX2TD/kUoA7J98rBEBE
	 2brVIKyIuZzK0CHzSvaufvE2M3Mk2/i9nMKl4/bIhzbfDgdherrNxOY7aS5ZVZjzFLkAD
	 BNIfJNWqj0dmqS3XoObNgmwvTIAt4QK2XoT2lMh/XsYlDGpmm8XUl5HDQJbKrGq4QxPYw
	 S93tA0Af6sW6/KrCvilQ2c0aPMljt25y1LWxvSqKHaE9MEKeHg4t2INDHPfSczjYzwwxH
	 wID61JO2GWDXecFw8/TX+xp5gPn5PLt8uGn9RfvJf+dRHlHHgRrYR/EIuj3q329EK8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USZ3yNRz;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004E2606A69A
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 11:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 004E2606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USZ3yNRz
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1315128eec.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 03:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939545; x=1798544345; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WN03Ycwub86Zwmfw6TRqtHJAzguspiDv1aUq2NVOtEE=;
        b=USZ3yNRzzgsqNpALjxU8kNBsOgNjALImSeOxo5QZwh8fxwDKnNH8jHbHzjzXZVUBnf
         PdR/oEpcai2KZZro0eRIXQJ9sFnlRUCuaBPkxotV/qKOMHZApa8iyH1Pvc2YmrWMhQGU
         BCYe27iSsc4b6n8BIJ0DAFCRklIPlK8p7RTEGuxA6jEllRkEXVwi6KRQRy5Bjvdj1DAd
         sukFM3mRZDvAuV9U8069wwPmAsifpfIs9JuacsV2sEcUpVm4hS8FHzXTU/Mbuk1+WV/9
         f2UNAan/Du/9IRAMvocexMWsvtywpJKxfkeOreYuqmK+qQ7S1bclOx6/lo45LTwBhj7A
         TGzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939545; x=1798544345;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WN03Ycwub86Zwmfw6TRqtHJAzguspiDv1aUq2NVOtEE=;
        b=IFHs7vbzFRH+jU5Y2rrfDwzJAQF+dpwzukoQ2nWLU0JKVN3p+1VDyGsklmnEB36awn
         M0oL++Ut87/rKCGoqsfaKIfC0pdBkkBZHTCY2Bv8A2L+uTezKg70ZMzvozQqh8vPSNC2
         pQyx8iQ1AhtBSIehQLph3pGUbMmSewKJIXG45rSuquboNjqSddEZ9EcD0P1aMISpFShy
         xCydmr6HJTRI8PH3TGiX12d4BNLCMKVMsUInb2gbyhNIiXtnXo6xnhWO/kfUPOvx7pxj
         kWHJx/GAFlRpk18FIrVjXFJfz6b3TEEpej4aQC3i4ktn60z0HaPBwpDw+M4v6/dJFWjq
         LA5g==
X-Gm-Message-State: AB4q+uEqqkHkFgtrG8GU7+Alr1J9Bf8jesDFAMZmEbVukivT2Fr9fS1C
	mW5XWt9SDN8SjXiKUuBXwPdv5u5/Y5pgkm1mbigeL8e2gPYlWQu+FRsJ3hLP7w==
X-Gm-Gg: AZFdTZdnJ3AURy04dYaXyHWsIIhN4wbOG0VJ5HHvN73RJKmHnBfq8VXv4WhzDuVDpOB
	69achj35cPWdPbrTR5q7Xm7L/JuY3N7DGESC5IxA6khDBvwGSXMJRbc2xs8sy/qzz0I67pZKqyS
	wbQHymcP1zwn0nB31H18LdAsX4qPBd424mFy6kxXFjh0FlJEUXPubKTNpvkZi6Q0JSNd/oDC5gi
	N+uXtqwEy7sFiWe8tB+KZQJQXqph1e/eFT6zndSZNb25nwJZhrl8GTp5QVF+cvP9CpJ4UStdHb1
	SGegUzPkGK1sXDCnf3rNc9XkGHwtihd4t/d04k9digvblqPzkZWax60LVJJnECZH1KMO9KU93eV
	N9TWD5lst4WftLEGO1gDA+VOxLRTyaPpmU8xGoJXTbIKNn02eRl7+VouK5ih3Z7KY4PAGp608V6
	LOdj5jaOIfixd2WLucctqTaxvMapxKxrwQVqyQpOnNcFADlxsuKvUwR77ELxufyz2jGBFleHx4k
	7M4rNTKBD6BDo3ij79UnP+6SGUmaT3vX8GYzcZyCcsjhFzobhgSgEanNz4y7qYRssWRf13BkzTN
	WO4dgGA=
X-Received: by 2002:a05:7300:7312:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38b278b98b8mr2426206eec.20.1797939544843;
        Tue, 22 Dec 2026 03:39:04 -0800 (PST)
Received: from [172.17.0.2] ([52.161.56.67])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm32999819eec.10.2026.12.22.03.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:39:04 -0800 (PST)
Message-ID: <6b2a6158.d9088cad.357496.5ec3@mx.google.com>
Date: Tue, 22 Dec 2026 03:39:04 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6544681382980689311=="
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
To: linux-bluetooth@vger.kernel.org, 294305068@qq.com
Subject: RE: [BlueZ] src/dbus-common: Add icon mappings for Wearable device class
In-Reply-To: <tencent_09E85487F85CDA00866D808DA7B6776A0F07@qq.com>
References: <tencent_09E85487F85CDA00866D808DA7B6776A0F07@qq.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6544681382980689311==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1251172/

---Test result---

Test Summary:
CheckPatch                    PASS      0.34 seconds
GitLint                       PASS      0.25 seconds
BuildEll                      PASS      15.93 seconds
BluezMake                     PASS      230.66 seconds
CheckSmatch                   PASS      238.41 seconds
bluezmakeextell               PASS      76.06 seconds
TestFunctional                PASS      1572.02 seconds
IncrementalBuild              PASS      233.72 seconds
ScanBuild                     PASS      857.00 seconds



https://github.com/bluez/bluez/pull/3087

---
Regards,
Linux Bluetooth


--===============6544681382980689311==--
