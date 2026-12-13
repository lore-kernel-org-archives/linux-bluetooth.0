Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150644;
	b=sqten7rOMmw8q5P0pCPgaqwbDQu+nNEa0xZuV3HRk4s51UCKpfTehZLzCLjB7DQwxmIi
	 pJWPu5TUxzqcWFhA001z1MU01V+RO+LySXaRO04GfHCfpM5cG7DjzvnhpYqZlBBc9NXZq
	 BLsqrzkno4xAw3tzn3EOdzQb1DuO/9n4+hZnkRskZffCO/NW1kAOyatRKo7P5IH/6Vpvg
	 7s5kPPgj12ZWNggzqEDT/ejWzbJzGfipQgaSN7KpgbqRhaYXIVF0M20uh5b0GPOtyH2Be
	 6ZHqUtPnLYIk+I+tILnzXeWPZAc19TeJWgG+Bz/VkYjng0Qi+eNVUqKxMGK/ywpKN+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=a/T5xBz4AAU/q6MwdyLAfyvHSOQyruVMVRLwsKx7Wzs=;
	b=3AkYHPANEUheHF80NwMz+CO33IoDr4Mgb7cJBm6hkgldy52A2tlcBlKayAWe19vfqpM0
	 yMsn7+Il2qdHada8uyn9D6WYc4jjG8YtPwPvVR4zCLadS15TWdTifWJtKvTRpSICqoNN6
	 hnCbIXC+SN3sVkKHOKsL7NUJfzw/QqELfrJk9474OYj8MAI/S5/ZNgSu60cD9jMtyCk1o
	 wRLLfVgGQybsRrmFKd1fNSP6cRyGwUep+D814Ecs6Tlmqka6PXOcVQ9+AkD8G8zSW/H8j
	 +oouwpYrMsrZP0sKQOYTsjzMWPQOXwWjiM/YeGT7mlm9vATTsyWtpSgOI87mqZjzqAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HeOklcwa;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85961606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 08:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85961606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HeOklcwa
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso2527347eec.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 00:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150643; x=1797755443; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a/T5xBz4AAU/q6MwdyLAfyvHSOQyruVMVRLwsKx7Wzs=;
        b=HeOklcwai3MHiypCGj75nscad5LOAOgoYj8LIeyiSGI2wZAozfzdbbwL+evvcUabPX
         6hJeimMJ7sQIec/jlnSqKxFqPl/jRvV+9P/OiUm6eKP9VOCrZWPkgcO7cjiHHBkUkxVe
         QgQC28xNqyHRqk0zBFur/+VgW4hRcylIpb43umGr0me2sXvG8hKQ0na9Dk0hIYzEupJo
         OueR1sLyll1VgE/IhTP4gbEKBNT12VNGSZggMfvzNWwNnwffo6adCekyN3SVfJRfTYV5
         EX7oiVs8UbzGm31Lwf1KqRQoVzQk7LWyficHzC2g15jNW5fdaTHTJlTEkl+6IMOFnOL6
         vGHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150643; x=1797755443;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a/T5xBz4AAU/q6MwdyLAfyvHSOQyruVMVRLwsKx7Wzs=;
        b=cOO0gbsLJ1OKM906BuIuM2MtdbmfT2eSUyRmixyghDp8KE+R6FzunFNFGE1d7iQJlK
         ZrXK7rdSu8CfqZh8TjDlOwcD2LVvpqGCXPVhU65Vwks2MvB2kCDfkgxqc2mKsOxnLj1Y
         jXzOLu1rX0vn/iZjzEeFWcsxvnYUACFHHmjzaH+o4mvewwhGmPzQZXHQWwdsjQCT2jmt
         zQyKdPe+rJEm4AWg1I3ENtY3992vDlLF3kO35Us6Pv+7ikf5B1kBRvyAlIJiGJBaAONQ
         58jFphqGDSAJEzYaiYvi4xG3tJZRHgSaTs2B5eeP63zJPF0XNC58Vsg4oUu4jWqNbuYZ
         5xnA==
X-Gm-Message-State: AB4q+uHwho4OmJQgIF5h47uhI7jas2jOOnb2B8FDaKUDXbpnjV1j+i58
	dmUuwtUOrHvCnMEdXtQcqkmyNRwZVjyGvLa0vkDaSWaDmGvr5WLuPUsn5Enqag==
X-Gm-Gg: AZFdTZd9xkBgWmCbxdZN/85cK9U+UVs94iVAEsalMIY5nLCi1jzVI02m0cgURtGPkAP
	Dju3Nf/ahNb7/vahiETr4txjVlWFRO/ZqHEiqAANu8FyWwgKwxdTmWo6jmaGkYiI2/TJoIdVxCh
	3Z2qE6228dRsqXzSPhTrPBnGDFA4DVSeP8JyqvCwGEkpzVOcClD3dw/Vo31hK/R2xFeZrooSyVa
	uhGlBQu2MsSL0nZudOOHKOQipyCZEEBTW5uFUjK31up2ug10hj3HEiAj1rE/JYFpAor+HqTIFIn
	ZM49fPuIJ6iosk75TfRgg99i5lE/jutYH57dxr9vfbCy2EneQMr8xw5XwJ+BasO1O/HIooi67HH
	YEinyfsf1NbXqfQPuNJkk6r1gjX/M4CfbEmC2W9wgb+/DTf/QNwQuj4vUA6TXqX5WYlVPsFexks
	iiU/rBrPJEbo7o5+zZQbO4oJWIe7lNadz7QxaZDCF3kULQ83SdOkkBv3p/kuLGQt26O9z0Owzx3
	fEzFgGBXtQfkLSF9DkOkhs9xnyN5zYybPzIA1ZSQUH++XzRJa8ERZqNnXLP
X-Received: by 2002:a05:7300:8182:b0:386:9e9c:867 with SMTP id 5a478bee46e88-389f4c73cf8mr5453706eec.10.1797150643419;
        Sun, 13 Dec 2026 00:30:43 -0800 (PST)
Received: from [172.17.0.2] ([4.242.196.65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm17694558eec.26.2026.12.13.00.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:30:42 -0800 (PST)
Message-ID: <6b1e57b2.ec2c7a27.30593d.7b8c@mx.google.com>
Date: Sun, 13 Dec 2026 00:30:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4530083808836962149=="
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
To: linux-bluetooth@vger.kernel.org, slavabirin1@yandex.ru
Subject: RE: Bluetooth: btusb: Clear BTUSB_ISOC_RUNNING before killing ISOC URBs
In-Reply-To: <20261213-btusb-isoc-running-order-v1-1-e81ac0da25df@yandex.ru>
References: <20261213-btusb-isoc-running-order-v1-1-e81ac0da25df@yandex.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4530083808836962149==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1241495/

---Test result---

Test Summary:
CheckPatch                    PASS      0.54 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       FAIL      0.22 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      23.62 seconds
CheckAllWarning               PASS      27.08 seconds
CheckSparse                   PASS      29.34 seconds
BuildKernel32                 PASS      23.87 seconds
CheckKernelLLVM               PASS      24.84 seconds
TestRunnerSetup               PASS      566.75 seconds
IncrementalBuild              PASS      23.37 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btusb: Clear BTUSB_ISOC_RUNNING before killing ISOC URBs

31: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1362

---
Regards,
Linux Bluetooth


--===============4530083808836962149==--
