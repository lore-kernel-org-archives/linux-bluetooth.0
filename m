Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405971;
	b=Frc/0PnsMe3eKsr6xcbx+rvxDcfGbRZpg9knCfmE9iB4VZYbIcceFCY2caaCf49enXGc
	 +2020NxgGhfH/iQDSbnwNMHlxovwVslWAyMWLhnjoWROsLvFMcgL91anbgmuIt401utYR
	 qKINId844Kyb1sdnHKnnlUK1xBZeShkHsG4AJWY1lPyqLajrRbpnknQLrfu6RXrg6xmhf
	 h0jFc6pzHUTYNYLDYTMYre+uHZIVTDlRodL/2Fu3mC7W3rb4JnxNr1Mhp58hI6Zi5GvVf
	 r0zpv14h/64ycSVJTpau4DqCzgPWNd/Gm/QbEViC3emdhM+EwPWd8uZ7aBuLAmXcn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405971;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Envelope-From;
	bh=/7UbRcZT49N7ARBekZ3uKq1b7T3YHxPXj2twylxsnmo=;
	b=VUQNMwyWU2DBuG3ldHPCz98EZrv507maYrJR9L3vV/kk8wzT1VoWNNFXDoloi5BXRSxJ
	 S+26K6beJLfFG/cpY6KWxDneXln2zj65nITy9ycdg641tucILxLNUlBkkAeUtLkPBQ0C1
	 T155FcJsXXXMQEdPkPJSGAx8kvK6ZfJL+RaLH931uTGCw3fmM35gW7x5eElFqDUxbDw6Z
	 lplCURzwk81d3emWmb4tr1jM2ON+EzS29Uy/Sk9/SnISA5MvIAtSrTHUOKaL7Sx1XK5kl
	 slaNpwwLCJzZZ5pYVk2MgMwbWUnWX+P43nJnbb5jR6WtR+/Vr/XwFA4/lUXg/i4Tuog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=i2labs.ca;
	spf=pass smtp.mailfrom=i2labs.ca;
	dkim=pass header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=PoZitCtE;
	arc=none smtp.remote-ip=198.54.127.64
Received: from out-zbxj-a64.jellyfish.systems (out-zbxj-a64.jellyfish.systems [198.54.127.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563BF606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 563BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=PoZitCtE
Received: from [172.19.0.1] (d205-250-77-214.bchsia.telus.net [205.250.77.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jq57N5rjBz2x99;
	Wed, 16 Dec 2026 07:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=i2labs.ca;
	s=spacemail; t=1797405969;
	bh=/7UbRcZT49N7ARBekZ3uKq1b7T3YHxPXj2twylxsnmo=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=PoZitCtE8Nsc+bqvtR8YIdWgrHzatNihBHKUTbjU8nbGkIckZ/7OpG90FKtI88Fbs
	 tenveP6kYhMoOqT52pWAx93VoTRkaCa16U1G5bBtp/ZFbEAg8yfCk1ZvQHVAdwJ8Nu
	 jUl/WKveV6sfkYhcPIiGc8xV5tvfensTsRkkEL8k7m/oyzEo/aFDgcELlroUFU2Fjj
	 1hC7m7LrWLgaL0Z8V3Zn9wVQXhpfL/MeYw68uxT+Qrm+FqGz9LHa/t0Op5WYpxvFdN
	 IVQSIMombMcBk9HVpvIzYQP7W6lN7vG0Q3EJDhJC6BI1P2+8bE6Wm/udGtmkMzEBr7
	 /9a/S7j4E/oGA==
Message-ID: <d433f86f-d03b-439e-b378-e4f934563233@i2labs.ca>
Date: Wed, 16 Dec 2026 14:26:05 +0700
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Fix HID connections refused with "setup in progress"
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 linux-bluetooth@vger.kernel.org
References: <20261211152520.12191-2-nolan@i2labs.ca>
 <6b1c329d.f7c117cf.1eefff.5d0b@mx.google.com>
 <CABBYNZJKDkGj5P92NQhxjPR7KQhsWGL+m_yfeKmp8F0c9u7ouw@mail.gmail.com>
Content-Language: en-US
From: Nolan Woods <nolan@i2labs.ca>
In-Reply-To: <CABBYNZJKDkGj5P92NQhxjPR7KQhsWGL+m_yfeKmp8F0c9u7ouw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Envelope-From: nolan@i2labs.ca

Resending without HTML..

I replied to the bot. It is wrong.

On 2026-12-14 11:52 p.m., Luiz Augusto von Dentz wrote:
> Hi,
>
> On Fri, Dec 11, 2026 at 12:28 PM <bluez.test.bot@gmail.com> wrote:
>> This is automated email and please do not reply to this email!
>>
>> Dear submitter,
>>
>> Thank you for submitting the patches to the linux bluetooth mailing list.
>> This is a CI test results with your patch series:
>> PW Link:https://patchwork.kernel.org/series/1240126/
>>
>> ---Test result---
>>
>> Test Summary:
>> CheckPatch                    PASS      1.24 seconds
>> GitLint                       PASS      0.90 seconds
>> BuildEll                      PASS      16.15 seconds
>> BluezMake                     PASS      238.37 seconds
>> MakeCheck                     PASS      13.82 seconds
>> MakeDistcheck                 PASS      122.18 seconds
>> CheckValgrind                 PASS      290.59 seconds
>> CheckSmatch                   PASS      241.98 seconds
>> bluezmakeextell               PASS      79.31 seconds
>> TestFunctional                FAIL      1112.67 seconds
>> IncrementalBuild              PASS      245.05 seconds
>> ScanBuild                     PASS      873.43 seconds
>>
>> Details
>> ##############################
>> Test: TestFunctional - FAIL
>> Desc: Run test-functional
>> Output:
>> FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts12-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed
>>
>>
>> https://github.com/bluez/bluez/pull/3031
> Copilot flagged a couple of problems with this:
>
> https://github.com/bluez/bluez/pull/3031#pullrequestreview-6334805761
>
