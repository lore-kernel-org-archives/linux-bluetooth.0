Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987775;
	b=slddQGdRikDo2SEzxOyd0qPhMzatV5mw4tf7RVu8t46ckIgd8DtJJYBz+GEAPXv1n7ln
	 LwpM8/RUNs0P2ACgDbYAuwzSd2dk9o8xAIO8aMvrlkMODjOCS1AWSuKdM5Wply2Gdg6ZO
	 kw+E5YnSEoYgEvZh4C5pFSDXDOHZQeKq0j3f4sv2WLt1eWu0rnQnXa+hCu3mCxfcRMiI+
	 1oWQACJ3J3/bG1XbwOtxruuCiR39wevCZmamWPqwpt19UJA/9vOxkgvT5QdrwAmJKUzO8
	 IZF7TQobvyLx6L8qp7jCDv7F/1kcX7i5GaN71gBmMyYAQPi8FbLw/9GJUB3Bmj7NMzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=KrRQjMQrmFfEJ9gPU5+3xenmsyGHPV/3uHMh40bDyQI=;
	b=NoLEhAeZ2dby+WGu6Z1cm0jgkmZj6YMYw1PevF8IicQP0Woqq82wCfZ0UxrY3wS4uK6/
	 KsuA9nob5pd0cNbpKy4WKhOmZ5BFQq6fziQLL93QvDmGcb7l23K474j1ACxwoATFkAQyr
	 qQVlGC3OKuDsBbi/CFhONYpDDSEasJKtvweMBsSr/ml0LraTGfrQEu3I4te99gs631+Pd
	 iA9icOI/7fiLPCirDuMEiE36533F5vCBkf68AHy9XHZ3SCbpCtjYqCC90NXPTAFhT5GbW
	 gto8AXz/mI26m8QUK9bdmGcrIOud8Q7x93VS3HhPMiGotgliDgl0/Jzjkm/sBokDBMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS2IxukS;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81178606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 11:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81178606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS2IxukS
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53644ab1f7bso4327271cf.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 03:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987774; x=1797592574; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KrRQjMQrmFfEJ9gPU5+3xenmsyGHPV/3uHMh40bDyQI=;
        b=dS2IxukSW4rjNr5yOipFRJX1+uhklSA1yFSDLW71oPo6/XQ+37BYs0FlF1h7Syahcu
         bG25j4JRNWWxVwFJ3L0FV2Ph1KTkD3z2tofSvXQOpnmypOk9VwEWBNBwczrrzkiJbQYP
         L2rJ+YwjeNI4bADyc4A/kYNGKi4HsbCkP2WGDRl6+AoeIVYkbP3xsrrkWIULmaU4Sixe
         E9RnUO3Ms7PP2nbV02ZWjH7w8DQvFFMyauXSG4xdZ+pQWzfA1L6yBj2GExjnXnYHVgYZ
         psv/l85drjLfqsGZMtFzyjfK43WBRgUS4PLihxWKxuXEZXriqs/RosXxee/g8xMwSlPw
         d3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987774; x=1797592574;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KrRQjMQrmFfEJ9gPU5+3xenmsyGHPV/3uHMh40bDyQI=;
        b=jecPCtWWHmpqgfwx5dsbaC6JfTfmPUxKfzD4mFMJqgxuD9yZF/zU7XFQCKz9KxMKFY
         oNapsc17belS9luzhmjK1VTaO8Ycgflcqqew5K8Gud7qT8pefXAQO6LV270Ne7Z0dyxD
         deukYT28hgwE2pm/A+rmaK1LuJjd378Jz20t2CtAGSM+WArE1T3A0vqMPHbV/p+KFmlY
         7PnCkCBZWsJ77zT6NkkDwngmUuQ/ovr2LULipW4/WdT66DPVS3JZ9MQnNvQA4fVH0p6O
         Z1ue1oFtb2Xt/qVwMJRkoVeJ83sxvkiGLZzFPCngV16T42hCoWyUpfwOTDW6kRur5Z4W
         2ZHg==
X-Gm-Message-State: APuU4Z/uNB6HROetg/8w2AcuUWTekCMtwaqvf1pmhi/Q6UH4aXjy0Lr3
	7ofasAe70c9glkexWKijnB7y5Ckjyk2rjhtJOqStvj0MG89mtD8BObgAl5QH6+LV
X-Gm-Gg: AZFdTZcvvgHGf9LWvJfwH7xR0lyfm80L1bsULs2B83p1gS/YYsMBYJIZOus5VN3q7DQ
	tVxkbDcimjSjrhYkOTKdIhoBppQIpOnHmd5pF0EwdoIdUwp2L6q8tJSZNUd2HJpcDH5XTFAqHTA
	AY9sDMOJEy8rUvmeo8av6r+6u4jYizHHDoPsY0Fuv1xJ7xN0XF2ylL6HOuZabs0yI8NlviXyplB
	oQF8m/IBZSfzvshkfUDPqT/axz4EbMvKSf3fxy0Wm6/oaI8NGWpGnCPuMtJdv5fovBjxUZFnOef
	QKys7X8Oz2x/Wt9ELOkcBH/9Lyp7ghEMdG8XL7vkk6UGAd8iTFrkJKfL1+Cvryfcm7+7vUl8Zv8
	2CgjlXv0xbCBm84B/mUjfDiB4HErf5yZ8BHwwop9CYzYEFlSVRLOtZG1rAmwY4eR9pT0kJlmoxK
	x5wsdaZSDdGdH9tin5owgrF0oKS9GquJ11EMOqfqEXrK72+SKkyYgJgV/z4IsIwClVn0nly1h50
	/RIev2yEDeR0myuUzSyJ+ga8cn7r+EwvjlBJOvRe/jSkDTszUBW9qzNmzXwKw==
X-Received: by 2002:ac8:5e4b:0:b0:55c:f5a5:3900 with SMTP id d75a77b69052e-55e991f2463mr40943001cf.62.1796987774388;
        Fri, 11 Dec 2026 03:16:14 -0800 (PST)
Received: from [172.17.0.2] ([51.8.153.129])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eaf8b2sm19042506d6.18.2026.12.11.03.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:16:14 -0800 (PST)
Message-ID: <6b1bdb7e.c0a35c19.32e1b9.4867@mx.google.com>
Date: Fri, 11 Dec 2026 03:16:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============9214119973962375952=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: Bluetooth: Load LE connection event length hints
In-Reply-To: <20261210215230.929887-2-cochcoder@proton.me>
References: <20261210215230.929887-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============9214119973962375952==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239101/

---Test result---

Test Summary:
CheckPatch                    PASS      3.09 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.67 seconds
SubjectPrefix                 PASS      0.23 seconds
BuildKernel                   PASS      32.82 seconds
CheckAllWarning               PASS      37.09 seconds
CheckSparse                   WARNING   39.62 seconds
BuildKernel32                 PASS      32.64 seconds
CheckKernelLLVM               PASS      34.82 seconds
TestRunnerSetup               PASS      792.17 seconds
TestRunner_l2cap-tester       PASS      16.22 seconds
TestRunner_iso-tester         PASS      13.85 seconds
TestRunner_bnep-tester        PASS      3.22 seconds
TestRunner_mgmt-tester        PASS      90.55 seconds
TestRunner_rfcomm-tester      PASS      4.63 seconds
TestRunner_sco-tester         PASS      5.75 seconds
TestRunner_ioctl-tester       PASS      4.81 seconds
TestRunner_mesh-tester        PASS      4.62 seconds
TestRunner_smp-tester         PASS      4.49 seconds
TestRunner_userchan-tester    PASS      3.28 seconds
TestRunner_6lowpan-tester     PASS      4.56 seconds
IncrementalBuild              PASS      52.06 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1342

---
Regards,
Linux Bluetooth


--===============9214119973962375952==--
