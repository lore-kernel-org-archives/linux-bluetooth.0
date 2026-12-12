Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049016;
	b=Enr2/6xQN3kd6mp1UlLu1eMEyaM0NFKaj0pAmdPWU6jI9xweqegOfzACZPeVP97Uo8qB
	 kMGVPtyR0YPd1wKwMGSXwalv7631khriO7GSCsq7Q5NkSvA524L1HFzP8CibY3MVGnI6Y
	 mAQHdhlZTQjiPu+uTt3fcw4TLb8kMYmImvPEaurQezCB1DBE94dsjw1b7LCDALSMPqIpT
	 OBuaj1ZAAHbovImcs+iIHjAQkH64eCmzfnHG2zWmCjwyp5Jsld1JhASneSZ+eMIyR591k
	 TjwnkdFaEI4BRbr+KDe51TobBEXcXTd9fMwIXHxUSBMJDwPHo5ufZtrMl9wwSwx772A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=dzSnyOs9nL40xuKXgImqblWQPbJDlYUmyZcxJnsbI78=;
	b=TL2+PtY6DZLqhkk+AaV2mO57mIU1Znq3Yg1KFeqoVUhPe0M1hpe1qbUDly7ogpjpLVdT
	 JaudQG55k5fddKcBkYOaWQ1oCQg5HQNvmsxXfEg0XaNw8ATXLt159VlST9irTO4VnMdUG
	 N0FHB19u85BlHLvX+gsmVuA6oCNxn9jiKG8iQXXHjvc6C+28USNoUS0q5o/3qCT2pnuc2
	 5rYqXHgqq0uguVRtOqqMfFfgLD+hPcA3dynMW376OjJ1PucgHAbSw9koqrfmWhQ6yqfPM
	 OBCK08ci/35hSaTx4tixN/tgUoyWq3+HCtVsGOE/bWpl9S9dXATbBtyB2nNkDSZQlAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUgz3CJe;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F082606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 04:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F082606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUgz3CJe
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-717080a2d50so2070238eaf.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049015; x=1797653815; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dzSnyOs9nL40xuKXgImqblWQPbJDlYUmyZcxJnsbI78=;
        b=QUgz3CJeI5hKM24gzFng1EKMJeKqKh2uPCLfxcycX9bsnQO9sb9UfdTFWn/MtWLCtY
         xpB9Y/ZR+sGv8M6b0vMEa3GCq9BOUDfT/4jOZ27Lbcijf7fhDoHEfrQteFVKERG+vH0V
         8Asres+baqJI6nJBFgunNuxMDDiEu0uZ3J9zy9MEWw/LDZCli2XOhGhMMmqwYXOrDiSg
         QPrle1aF/XbNNpGG/M620Hy0bi6BANwrnL9ZlhxDDMeRhX4+51sEx8haoWix/9j4JuFF
         IUnGjKPN5yBhRXJBl3PaTzISZPa4ghfkcYitg4hURFovElDz0hqPQ/jafxiOthmhIlWj
         fz+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049015; x=1797653815;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dzSnyOs9nL40xuKXgImqblWQPbJDlYUmyZcxJnsbI78=;
        b=V7Y3g8abawWsOD23pOUbWsmY7qA4kRGSDNDen2HOvdHqjbvFmIz7tJdxs7H/L6w+fC
         Dsw6gMJJtkmwk9j2FTXBGO8Pjq3eqogJ5tQtXv7B7E2VohD7k05qFOeZsewn6WjC2avH
         WaBxMV/RkDJw4us2y7N2YaO94DSQpKMq5kE7uyet5eBVlj9TLSPB+uvwsK8cmaLLks9a
         x49/YLrMyz1aAkrdRCOpTLc19lZpsHcEBACjJQ+J+RSpKGEgYhRzIfYmN7LNG/SxzXDX
         qS42QteBmCeyPkPLU1BiaQX+AsYW9AINVs+WDG1RcUKfK29gPxVW5GdW/0TbKpSkAZ/6
         hPXA==
X-Gm-Message-State: APuU4Z/WgEmUm0lil+pcz0eCYtmEs7uk7hif1Oq8mVz66mk2S25P4g9z
	6GJrQvpA+cEibz8g4jI7oAV3QzDRFeNtM4bJeos9MelZcHX+jDpfsnPz0P7h0PId
X-Gm-Gg: AZFdTZdjhDEbWllQ2v7XTLPZoe/OCDfRISjWe1+fmS9vD61ZhEfrueOT04wsfGD5AWO
	YuUWsSF/gd4KVxW6zuGo8CYOb8Ryb7QKQWbobJm/8S/2rSiDpRyzv2BYFQkFKHKvotSYXJs/SFG
	C7k3Dz66Pqa7hD2eXs5qfQj0WJ0gvHTpCw+hIgTL5N+QnnepCrdDO2+7sgviLkVGtC11qWiodlW
	2q+v46OWAKBuRGRGHi/9UOjJfLqrBMtFHqU3Zwd8w+JDMlz+HWU7TsSBH3MWc49awlUV6wojivI
	lFwkzWqE7S98jwSlRiSEc7WPlq3WD7i0OO4obHwC6LnU23yf8YYIdCqlcqgaF+DDPKi+dmkjVtk
	Q9FrDC2lrfQ3IaAgSUgh+F/lRH4koGcHhxeLrds+uxQUrlmEb9wetsFvIr4kQHWeOMxG4LMVXXV
	/7hrDo7u8YVOZ/FiqfR9TkATJNxC0IYB64OGrS1GuFRjq3pT6CD5BQ8qwk0ThsiSylHZHkTvuvb
	fw+E+GbULocbI4kzhIVrhPxEMGT7jMyo1Kzel02fWA0wFj+Z5AfnNnEaLamXg==
X-Received: by 2002:a05:6820:e1ba:b0:71c:51cd:42bc with SMTP id 006d021491bc7-71c51cd434cmr2749559eaf.17.1797049014719;
        Fri, 11 Dec 2026 20:16:54 -0800 (PST)
Received: from [172.17.0.2] ([9.234.22.220])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd67559sm477986a34.16.2026.12.11.20.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:16:54 -0800 (PST)
Message-ID: <6b1ccab6.3dd2ed9d.314b26.c4a2@mx.google.com>
Date: Fri, 11 Dec 2026 20:16:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8493651438567134248=="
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
To: linux-bluetooth@vger.kernel.org, will.burton.linux@outlook.com
Subject: RE: Bluetooth: RFCOMM: bound negotiated and received frames
In-Reply-To: <FRWP193MB2760C3D972EF34AEB4BDFA09A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
References: <FRWP193MB2760C3D972EF34AEB4BDFA09A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8493651438567134248==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240007/

---Test result---

Test Summary:
CheckPatch                    PASS      1.79 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.81 seconds
SubjectPrefix                 PASS      0.27 seconds
BuildKernel                   PASS      27.10 seconds
CheckAllWarning               PASS      30.89 seconds
CheckSparse                   PASS      32.65 seconds
BuildKernel32                 PASS      26.96 seconds
CheckKernelLLVM               PASS      26.94 seconds
TestRunnerSetup               PASS      635.33 seconds
TestRunner_rfcomm-tester      FAIL      11.31 seconds
IncrementalBuild              PASS      29.24 seconds

Details
##############################
Test: TestRunner_rfcomm-tester - FAIL
Desc: Run rfcomm-tester with test-runner
Output:
Total: 13, Passed: 11 (84.6%), Failed: 2, Not Run: 0

Failed Test Cases
Basic RFCOMM Socket Client - Read Success            Timed out    2.008 seconds
Basic RFCOMM Socket Server - Read Success            Timed out    2.007 seconds


https://github.com/bluez/bluetooth-next/pull/1347

---
Regards,
Linux Bluetooth


--===============8493651438567134248==--
