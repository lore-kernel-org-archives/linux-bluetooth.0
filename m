Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798909797;
	b=QXqG8vi9HBat8T1afOLObwDuaD0Ld7+/Id1LA/CYquIfyOPwuhL7kIOMpAAWxC8wAil2
	 ORLVlu4UlfVhRFAtHf/2v7q0hYoXocp+j7ZzVmtm9o1E5l9Tp2OEqaNFwH6wlz774RVrS
	 PLZr0feh/SLDSFEhSuKgN7X+rkXuoOZep85H01jQSHCe9Q9FJYPA6mBMcSgmja8+4g2QQ
	 GZE+5+SkHfZxYj8LYwY36Q2fDMC8n/VEv/QrBO2isADCoP9Ugw1fxNfoHXNQKf+kxxnow
	 x9bUyD0JJl884x/7k+1/OMUkYFdDuWp01eV8q+5HVDP424RE0rEG9cPgA0r6buNypAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=/rFGxoJQ4QyY/klZD3ryrSzBLbwTRGadud83YDkz9Uo=;
	b=C7zfEDunxbYRLBdx87CpYgjXhb825kMMxN6Domsgov39bCV72KHY+T1MxG4VJBqaNW81
	 vZ/LUu7HQX5OsQDIISsZNzK706oRYmcOtnpjhGLsyN9eqk98yYMXNCVtao9RLxqpPOmP3
	 n6S+TZwA2qgwEKeKUpBem7/7y3E03VQeHfT25WKdxSIPJUEc4pejtpwauVpkyRkqoUeEf
	 ePTxUaKDjqnmWNKA4Eg0zP5V8+l9Ct39bzAocGKP51Vm/YFnPmEZ8rSKpfN57u6PcdvL4
	 9J3qwipHv3uNGBrnBlOaXZ7XL2MECk8JBuNHqVAW2YLcYTKGo1+ICUNEQcbgJC0Gswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQjBLxr+;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AD0606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 17:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQjBLxr+
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso21146117eec.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 02 Jan 2027 09:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798909796; x=1799514596; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/rFGxoJQ4QyY/klZD3ryrSzBLbwTRGadud83YDkz9Uo=;
        b=RQjBLxr+LlgBFHVmCOA1skDQ2K+Ebu5kaIFYFibESYKxucqCzFW1aSDszCbJdAsI/u
         6riwwadYU4Y/zYVaJw6ulr9Ue0x9QttEulWMMKP2OxqfO7wQGLBAPJqMetxTStGYRi62
         N7mhlY9+XpOwaOY3JP27HnWgkf/pDYpqlTPPVUqonfcKVK9tZyYKPL5ew9wIkStyyjr/
         6HZ6Qi2UE/FrLHCN+Gzw6nqbfsP8Bs7bV+s5EoTHpeSzusOmvIADM0lAmgUFrihIG+Yu
         kt+VVaqoLwJAjqfFZlwy+lGAfVa9sDa3G6IdJd4JjhzMRRobhpu705FdNtBJt3QH8PQ2
         ZAEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798909796; x=1799514596;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/rFGxoJQ4QyY/klZD3ryrSzBLbwTRGadud83YDkz9Uo=;
        b=U950+BGBqNGKjbHEWnQKsJLzM9UfJJdYjjgow49LjCrduWZyMTgkRF722AlwfUVZQZ
         35NDF757f5wRQm8VrzwDEqoEUDno2jHI0Xtnu2k5yzwHW+d9wiZEfeAnfeZxeLYhEo4D
         fpkhHL2aq7msgnspZnv2df5igd1sVbExF/rRyLjzxXkL6VDdX7TZxbHFg1NvKsxCfB9h
         WWzNJ/0myLs9A0EVwM/+/vC3lLncFDXgwXa45cCjVzNbcrwlLsAaUjcXeVZG8JiW6G0P
         wRlPmjeB0lgMDQ5JgLuUJrD0nIm/MapgxkBuG1TCocXuHGpYFJlRVCY3FQOzALEVq0/E
         qAlg==
X-Gm-Message-State: AB4q+uHI5cRipk7xLXfrQN/kACvlVAdTJf6AyCfvfsQyKPfUzOXURpt/
	cOiBIOVJRWdGZ6bAeBG/NDj3kdEMBBSLMp35mXk73YI+vn+DeOCrgt/P/KMjFA==
X-Gm-Gg: AZFdTZdyaVzigUr5Wz9fPw3G0fdt9Iq+hAHUl2XxJZ1wSRgMklzK1XHFcAGNoMaWYUX
	Zbg5nQrcd649cNJci/QHL3w56Si5uGpq0bZ4AiGrWQNKATdDDLe/Cx9mF9cqCegPsX07D42Eq2r
	A6EfXpnIj8CP1pPijw4i6gU7HOpcvLJcSkb3+IW9JgpJKFZpuh/N2zvkX+moarUqZX8AldM6AIb
	yhvSutUHd3ITGQM6wr2nA2EKTkuAtVip6K2JGN6LlQFxsMh/ySkmaJFW7JeI/I7TPkPvflQdoFt
	mY/0WeyiKCqe9VeVeI6M9wo+7bpCdO6QHRHg+ADRVWeB4LNXuNzaoMg6bBPXDpmPelI/BkXKA11
	3edZVs5zh5AsnNfC24cqyONsh1J92BV33s7VSVW4JsEPksYnsLWJWblfvw5pYSd2Mna8KuoCgtn
	+CeUXdSF0fyljUN4FEqu/OdiV0LdrMCwi4CNzghUffMOcgdae9wkpQHYdvKvnfd7CiL1TxyDyJE
	wBhLgr8qxcVPlFBL3xHP2Xuj1c6MYAWeIEbH+am3CsD6rE2MQLUbwAZaiT9kY1xSnpFdFedvsSH
	c3S7ZBg=
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr50799955eec.17.1798909795828;
        Sat, 02 Jan 2027 09:09:55 -0800 (PST)
Received: from [172.17.0.2] ([40.75.173.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm20328900eec.24.2027.01.02.09.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 09:09:55 -0800 (PST)
Message-ID: <6b392f63.ed27a2a5.29ebc3.2782@mx.google.com>
Date: Sat, 02 Jan 2027 09:09:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2149267166165424845=="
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
To: linux-bluetooth@vger.kernel.org, anisse@astier.eu
Subject: RE: Bluetooth: hci_bcm4377: suspend and resume fixes
In-Reply-To: <20270102103644.350119-2-anisse@astier.eu>
References: <20270102103644.350119-2-anisse@astier.eu>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2149267166165424845==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1258856/

---Test result---

Test Summary:
CheckPatch                    PASS      1.04 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.07 seconds
GitLint                       PASS      0.41 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      27.34 seconds
CheckAllWarning               PASS      30.91 seconds
CheckSparse                   PASS      32.74 seconds
BuildKernel32                 PASS      27.27 seconds
CheckKernelLLVM               PASS      28.68 seconds
TestRunnerSetup               PASS      641.34 seconds
IncrementalBuild              PASS      26.64 seconds



https://github.com/bluez/bluetooth-next/pull/1493

---
Regards,
Linux Bluetooth


--===============2149267166165424845==--
