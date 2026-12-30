Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656473;
	b=kItwhZtFUrhefPf1xDdnUWMblWN9EUGaKk5mZV2htKCyncJq0QzltM0gFLlC2lQSzrlM
	 KpqALLzcb3TdM3EKy8tJA3FMEnOvQM+pTWXds1PSQtFFDJRByOkHY9dgltyvFNZCJVdNE
	 nDJuXgjw2z2St9DNQIaXOx+leDKmgWGtkj0SaxT+utZVQk+xtwDTaKR9jAqE0DS4n1J3z
	 kFKxkyuElwXDnmdOLgt9JPXaCJfdlSwthCMvz5rqi9atD1MMpWMmoDOoBzs8kTwHoVvX6
	 kF8RWb+AzDeUF8DfzozH/oHtQtjo+RCNNpTpSAw0kwC+ippdoaxNHw3iOkaC6pnkaIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=tR6LMvxBnzD60LHlIrw/8oOv0ohMBgsZ8YO4Kjp5h5A=;
	b=N+1HEBtbpJ6nPte7nxMXhXrWJ2V+KX6ybERqP4+QqL74RAucLQLFoNGsvzJX0NmLkHah
	 ETznb++hUiBYyxfm32nWMwzIdkNoa+yan7yzryGXBXi7tIY+wJssx6FBFJIaEt1Ns4FBB
	 kn9tPM/0F/Am94BhsN5AMj7RyHQMs8dWrwQNXE3YzT8hl7wUNRZUunvqkQRL751iltetO
	 SEqRXlI+aeH03yew86PkOUtOPrfTjSZNaiSClNHTUvY2KR6Pmnt5v+xoyIoaqavidkNuO
	 m58XESIvaOE0qdm65Idv3v7BEsYeQx91/FiC8OXJr1BHgOFRERZcYaeiuUAXgnJydBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g4CEl/dM";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D08E606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 18:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D08E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4CEl/dM
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8661bde0190so5201696a34.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 10:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656472; x=1799261272; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tR6LMvxBnzD60LHlIrw/8oOv0ohMBgsZ8YO4Kjp5h5A=;
        b=g4CEl/dModZM0ZINTeXwf9fXHKlmM7tuBGmSXaYgXdthWAowGt0WpnK+i9Aezv/r9o
         6BSFhhQ/9aUIZiaZ7yboCSUq+abD/6vqaXNf8tFljJJxP3w3K50eXchxwKb99I8wf2c6
         Nh1AnAOweY0/yPpah0VvjrY51e6jt3lxGgVlLI0N6dY1Cm3cxQW2WdoqmXLGyYvuiShG
         pDTDhbBjadVYtqFayYSA6nWBAi9RofYdxg6EL+0MCMiIUmxGaW6oOJLQiLr6h01x1T/v
         xzJxo6HHR+o9zeAR9ZNibmSJ7ypUtu4BN2r2G/MOd6+BpYJ4NrhTRW6T++2bWFpiR7ll
         AxhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656472; x=1799261272;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tR6LMvxBnzD60LHlIrw/8oOv0ohMBgsZ8YO4Kjp5h5A=;
        b=dG9JR6qd67/sk/jjXjnC2w8hwZ2vvlyaZAc/C+5y3fKzkI7LcFhLd7Xs/FVtmuKYF9
         A/SqhF0eGssakliiAAmBXS64vPCGsMaGMydc37tV9OkcvxuWC45PNGIXH0Tf3FX+cR9z
         ozk+4NnKsyf0mtaz9NVfCrf+ZKhZ1hLrUxqI/Heeg72jJ0YbLxW8si0NfpYBq0YqlENH
         Xkn593i8hSmjem/VjAkvDMQ7RwybNiG4hQ8IQksKHyRVVa1Kpu38p3J/7zN1lzWBtPLA
         hlH45b/2nNcBpMC5AVd5m9tGBoXYlQejvpd7nxDQbKkzx6A5+TO68qE0jnCxFXZOTBqt
         R5XQ==
X-Gm-Message-State: AB4q+uFtvnT1ctE962kJnJwpuHErSusc4n9inTHrFOVXlcvts1cy9VvP
	8f+gmL+wxlNOaPd9vlithgriWsCmj3LVFZ/oq0O1jeAcqKxhVTLpS0WGbyNniQ==
X-Gm-Gg: AZFdTZezcBg7ldBwhZ9pUWJ5OrYFO6HiboC9W6C1MVXQdHck/pZifupi4IkZKvqMFk0
	p5qrO3EhKsw4vpTYPfDKZg0TV97eu5H7GM+60LUhKVUR+7j9HvOY66+VLpMf6l/WPHDdtt9bgzf
	FhW3qH+SAcmHZvZDRKalFGo7H5IWxXUsJCDz9jQsLXr2xyLAhG+lteoynC433HIbDQpkjlVNU7I
	FN0uQ6zgnESsVzpQOEu3AZftdObZvE4bs8Ld+K0A4YMfTFxBsdk5AsVUfIVIueVKuxVEsU8hbp+
	nUkpN38c9w89Qpyu5eZAbOzjMtiUrijcR7K3qMhkfMQcno6iDpV+0MJU3OZb+LjuPWDDo1shDpn
	0ZW8xdK1cih8sqb/WGDaUxrr7nNaGmc8zN2zknbj4zgZqRkUCYOTFJ9cHDB6f+BmFaw/4PNpavK
	l7Bdgs7/iedpC2jBvTblVaI1gU2Gc93a67DsCc7oWGgHAdrWkQOh+b6woXN5XjMH5lDA9rAI+71
	SDcH0KmNI6GKsZrazGW6RayGACa7l+6RMh5hpEyrVOk03b9i4bOc+1uIiSElsSqlbr6FoFAcf9v
	YYZvjNc=
X-Received: by 2002:a05:6830:2302:b0:866:1c15:a466 with SMTP id 46e09a7af769-86684026007mr24676155a34.22.1798656472216;
        Wed, 30 Dec 2026 10:47:52 -0800 (PST)
Received: from [172.17.0.2] ([20.40.253.98])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm34036661a34.17.2026.12.30.10.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:47:51 -0800 (PST)
Message-ID: <6b3551d7.85e15926.33ee9.bab5@mx.google.com>
Date: Wed, 30 Dec 2026 10:47:51 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2430126853399020770=="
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
To: linux-bluetooth@vger.kernel.org, smorag@akamai.com
Subject: RE: [v2] Bluetooth: ISO: drain the accept queue of a socket in every state
In-Reply-To: <20261230-p-24-v2-1-1878fd1112e8@akamai.com>
References: <20261230-p-24-v2-1-1878fd1112e8@akamai.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2430126853399020770==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257112/

---Test result---

Test Summary:
CheckPatch                    PASS      0.65 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.28 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      28.16 seconds
CheckAllWarning               PASS      31.68 seconds
CheckSparse                   PASS      33.65 seconds
BuildKernel32                 PASS      28.06 seconds
CheckKernelLLVM               PASS      28.12 seconds
TestRunnerSetup               PASS      654.51 seconds
TestRunner_iso-tester         PASS      17.23 seconds
IncrementalBuild              PASS      26.23 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2] Bluetooth: ISO: drain the accept queue of a socket in every state

60: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1478

---
Regards,
Linux Bluetooth


--===============2430126853399020770==--
