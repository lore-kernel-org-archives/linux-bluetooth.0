Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015001;
	b=CmaZyqSWpBnXV0RH3wQa0s2Vosgw9P9qkk6gRFWXhgiNdnB13bpldNF59CtxgYHyNjBw
	 Rcl9h4UR8jvm5zkcFR39hXnAMLEzrhDNxRM9blHEDhxzfIw85Vor18W9zY+KhulLVG08D
	 RnTeuaLD2EDyEkAXYvIdm+tggkL3WC+eg3vszoci6JkVoOpUVwEjhNUKuM2pKKaDgV0UW
	 qjQAljo3bfBg6BvXxGjJp7ojyqcAWWONcmsgWxMdS0yjh7vDTGazrIsGH2mEZKBCBBCak
	 hJaapDCjpF6m6irSkizZue/9LuCz2lO8a6vwuOmvls+AqaSYjL2uMhKYzC1ChQ/6J+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=2nrywmwkbrZIn9Tb7eRa0Ves2aZRBBFiILpD+lDnj5Y=;
	b=hAraGJC2FP6hB7jzw0VfpwphNkZz6draZAkP0o15N0mSnhGUIXyqukqDiW3DEj+ff59L
	 /4zW6MU8nm5XPYXF9rVpdPi9DOKYw6/RMq49BCO6H6egx8to4JMSe1e5S8s4XgZ1Yl053
	 TCUssN8HNoMvQIjDn7khbUbcPjzI80fRZIcKYxAcYvV/gbqd4IfcDBmrfrQJhIibk+w2a
	 MaOa/g9zOlgbZxtDF/HseE6V5yta3zTf05nnz8nQgvex5tN/oszUKrM4DWwSgWBbv598h
	 3YuBnbkXo4JU34QQns6HiirEg9kaHCLCmjD+HCMa5M8ut0/y3Rcl2AHLJITnORBQ2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8PfLoP8;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A23606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 05:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A23606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8PfLoP8
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so5870980b3a.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 21:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015000; x=1796619800; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2nrywmwkbrZIn9Tb7eRa0Ves2aZRBBFiILpD+lDnj5Y=;
        b=Y8PfLoP8SMmxvhxdlhXzUHSKCsgkDGxSDIDtOFbXicMJ8W7TeaxWvzazhKH20N2apc
         b6l/svlfz9S88XWcINlAFLL6sgZP5oPaFbEkcOc5B+zt/TCfT3k37Z+h3MrCAyo1p8a/
         c58FyA/BX3fHVFMXefdS7MMWVf3JF+P1o+YLuSD7ByhVAxXYGkM2L78cr4fT/IKeeOcP
         AjOHPB2kIXIk0L9rf/z2cLhIzqjUQrc8HpuzuBzlBfyqsDl1vKN3KrBszT5qMjczwW4V
         tkLidn+YkqaqrRXCTO1Iw4y018YoipMiQ/R79c+hsP0MY9DvdHRZCM6jW/BOo+T91SiP
         4/ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015000; x=1796619800;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2nrywmwkbrZIn9Tb7eRa0Ves2aZRBBFiILpD+lDnj5Y=;
        b=TvUkNWicpeXzc0/IBcXCY1ByJ8kbeSvJHvBDJphU8RTFRpTixsxybwuaSrMeLyu+Dc
         vQrzNVljIGbWnSdpnrxj/9/7imY1dsoElYWYr9z+qNgF2i8VHjq67qxCumhTAvSpoSw5
         LNhkz4hoC4dJ8c5CQQf9p2ItUyfH/hWorB4osuaPd51e4CMMmXgzwmYQgxIXtTfJYUIa
         n4Cx7cAvkEMuZDUp87kNqGFlthQwBXXROiDF/UmekEEO9k+vfitRyND/ZeMRrgilgiYk
         m9f8u03aDmiC7YtwDFBZ+Y466gE/UYvRolof6egU74j67M3yDreJ4qyBlkK+0hvdLFaC
         mZdw==
X-Gm-Message-State: APuU4Z9Q5tSWtTSz81Z2QP9klU1VEUDi4sBCyF/jFBEUHqvXcTKXFLqs
	11XTP0KIbmEIyDmkJtbOEXjA/KDDnUvyh3H628WH8vNeqfcCvcCqEXzVV+WV3eRI
X-Gm-Gg: AZFdTZexeVP3gnYUY1XYstXPGnuC0E8ApF+qql6zt3cCkBLu0ihSuhsb9GEojFOcYY+
	Ow4VuXlBzlrZLeBRCaCWQfmW4OTxfxZAcnYQXADzDZe+YVbSPI6v6BYPjOCOIb4eNJbNct3/Iaq
	g7ZVPbdHl439HHsSV29bZ2g3g7klwBqnpaiAmmMth364tkMk3MB7NQ5/G8WjxtTS2RPtv5enwFL
	I23sihET5rWe5V158oG8g8AqzbwMteAnhEZUrqh2WJnk8eRfxhSn82GoqwhLkiC+Xa5kZ9nUhP3
	7v/andFT+AlF52MiTvOBGgEPqb7fxK6IO/Ol6jxYJzjotoCm0+FUaJNVNboiW3+eNzyswNVgwVn
	LpVZa76pnzqQmeuPBPyo6Zj+24CejdQnvbtUmWMlkIhS67iboOce5dphW+KQC/H8yWhx0fetyl0
	WSq5nO18bilJCpzC+n7rXAD6JWBRXT3D2esy38PaFO6gR+IWOa2QOdB5aoX0GrVfPQ2HBEv4ou9
	M3ye+sPKoIG34/0uaGqTGvvrKWgLrPIMOLDSLAGsO6gNkHlS3jE4wDa++Ox7nk=
X-Received: by 2002:a05:6a00:891:b0:8a0:465d:38ba with SMTP id d2e1a72fcca58-8c7dd9d67d6mr23270609b3a.24.1796015000380;
        Sun, 29 Nov 2026 21:03:20 -0800 (PST)
Received: from [172.17.0.2] ([4.155.199.100])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c908a56acfsm16096142b3a.23.2026.11.29.21.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:03:20 -0800 (PST)
Message-ID: <6b0d0398.8768a508.64826.6358@mx.google.com>
Date: Sun, 29 Nov 2026 21:03:20 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8964015182643162124=="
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
Subject: RE: [v15,1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
In-Reply-To: <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795807576.git.github.filter194@slmail.me>
References: <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795807576.git.github.filter194@slmail.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8964015182643162124==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1226096/

---Test result---

Test Summary:
CheckPatch                    PASS      0.49 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       FAIL      0.19 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      24.05 seconds
CheckAllWarning               PASS      27.42 seconds
CheckSparse                   PASS      30.61 seconds
BuildKernel32                 PASS      24.35 seconds
CheckKernelLLVM               PASS      26.15 seconds
TestRunnerSetup               PASS      564.97 seconds
TestRunner_l2cap-tester       PASS      15.42 seconds
IncrementalBuild              PASS      23.31 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v15,1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs

24: B1 Line exceeds max length (123>80): "- KCSAN full: 138/142; no kernel alerts. All remaining failures match preserved v14 failures. One prior timeout now passes."
26: B1 Line exceeds max length (93>80): "- KASAN full: 137/142; no kernel alerts. All remaining failures match preserved v14 failures."


https://github.com/bluez/bluetooth-next/pull/1250

---
Regards,
Linux Bluetooth


--===============8964015182643162124==--
