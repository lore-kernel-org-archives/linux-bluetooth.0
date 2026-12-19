Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688016;
	b=RCbut1DEIyfchVBo5LC1Ogzm9m8ii8sdgiDMp03oPqsIQlfoOqJZIBI/PVsVhL7btQrQ
	 LFrXWLLVIJFA0mBAy8nMa2ftTLbSe5/oPL4CV4hDdELc/RJneS3oy6ZmO50F4SBVy5iQu
	 vC5HnW0r+EKbxbypG9b5xv58A2tf5cp1j85dBqrd2qo9+28APktx/jaFIQoRQBSHliEvJ
	 ZwxwPIQh7uY1bw3x6OnucK7gwk4dyBYG5ufI9oBgw28SRR1Q+x66WBX4EdqNi8lB7y6im
	 n22VpVeiOROr1z+DAhffcrqRJoSXY0x/N0WH7FsB/81ws4SQyB2RPh5rX7wqEKqR+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Ys4T3KAJKHcqYBT37ndq4cB6XyhEE6krDtZIOQumnxA=;
	b=ZM7VtFYwp3AyJRxt/RO/bUdfeb41VjkPvrnHat+w+/nAcFCR2cr3+HwdFA5mFLLQusRv
	 INEH8U4DJvaeRUFC+5vsp4+uJ40QOfsQg6I4fPx1VITdZy86tZnbZItQgHzIw4fB0L9XK
	 JRdxVyczIZfw8qs9i1gyh7P8udX+gMjpR4yW2bGliR/oHty6h6IXM3yWFInbQPQbzFFyy
	 +uF0A7nSeh4EP/H22TJYbzoyd5Y5cJzlrWjbfekvNS4xdNJ8NnaQ2w4oBQPpR+KrWow9X
	 XDP9hkk45/7gM4KqY0uQA3VIiOf8YT/Vcf8C2CKXwB+GXCmoOHtj8QA5tfNROqP32jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2Fd9Gjn;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57C0606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57C0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2Fd9Gjn
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5361e313e63so31404481cf.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797688015; x=1798292815; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ys4T3KAJKHcqYBT37ndq4cB6XyhEE6krDtZIOQumnxA=;
        b=A2Fd9Gjn8dLoUgETMM/wyfMkBr/FHrg6SoupDhDtlhi05Xq+HDSjluf9RbR4o9sXhV
         CgkK0C9GeJhz0pAC6hWdLxh52rR9DDZY9DimyAWMpMCX/8nAI3JGGoquUpylvfnSXkD0
         dg4pQvAijn7VGba1jVK9MApm4D1CE93WJ4xk9Xg6iNL+FW/ZtVqCzefhbF/g1CIMnx1H
         iCBzgWDYf9/hwb/GR0tEC8D3WYJ3GMTfSyv0bmOHJ7/3oii7/H2vvraTjsWeYrg13nYQ
         oIXKuq0qUuT+xzDNvX2bMq2yeME7wU5hAQEv9ANLVBsVNRL6ypJ8XzPuTFIqJUaKG6WU
         iDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797688015; x=1798292815;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ys4T3KAJKHcqYBT37ndq4cB6XyhEE6krDtZIOQumnxA=;
        b=ziYIC4dyQxWzUHx9fLHFkTEZO0tOYvjH7eO1mnNdv5xnjOQf/0CjS+2T3oXJ/tmodf
         PwkLf0JU5GR0ejj49UfWPjP40EfL0oalKHIydW4bxQTH0mi+AZWoJcNajL2II57ISH8F
         Li/+t5QPsYnlJxT/1nDWANkevp4/qNEaSn4DBZpdERAdohr1qM9b11ZjRfpBGAt+JJ0j
         fQBDhzOerbOLdU+j1H99WUEULBooiW/9rV+HHPuXhyruuk+hMAkQZTriONHaHTlTNo/S
         pKDsaW6RRXcSQSrVjkeu4T9YEaKj3l9YQUnLgzshsWNZG5I2FNmppvd05fRVraeP+Qu6
         Jt+A==
X-Gm-Message-State: AB4q+uFqxz/lqhhu4Z3i8WISis+kjqIfF413fdx2x5r/EN7VOs3XguR6
	KoaXqgKcDp3Umzx9ARMhAbCr0DErFK72CR2XupqAuptM2vhd0iG1BOTX+rMWsNvY
X-Gm-Gg: AZFdTZcjBMCeia8M2SSQftUrDmtjtImA90JKTC9ia4BhfvY9ZaSpfXn8CjoehUfTJnQ
	yjIbUn76NMOFN1aCvykdb20RPtYINYrtap/TqS4o/bj2VUeWUL97+1hNzaQF7Ecl9S6xOn/faHN
	jqBQAl3zJ7cD1VSBiDb7qvlxKK0HJzNzFdtKNbnrxo0xTmLPpvZ8uJWOFi4gpXYo7+knQlxer7i
	HmLFSpQJqZ5llkI3XDfDxtk70jVbwScgKlfEOmBhFANl5zQ8P4vy/29ZziFZ8hKNeVrnlMDaH2c
	2b/BKFQI1ujDjOR+Ta//IV7miNhMt6Z3wWNDGETaZC0hkRoG3ClR1cyAE7jc8K2IvtBG48WIzxs
	CzWr50G+Cq8lb6ClNDO12Q/7128jHzigEho3ouYRwkFW1zM1MSidVWUILHEV/Mdf040H64RstE7
	BZR9NoSaNlWU4jP5oaJJyq/fmWTfBFPPGQTZEPCZfjJFmG8uruuwlhYj1eD4dmC/nDrescRmVXy
	jgReByqxXo/lL65WS8TYQHwbeKA1FRCs2K8yilf3F2NKLpQVEFJiXqeh/xGp7/Th6Y+OQEvn27c
	xvyZW69ZYIFfCJvjoTTLWtb5W6QUlRmLoT2N95ZSeDCrwidFDteB
X-Received: by 2002:a05:622a:14ca:b0:560:2503:1dd8 with SMTP id d75a77b69052e-5606a62271emr27734931cf.57.1797688014813;
        Sat, 19 Dec 2026 05:46:54 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-132.compute-1.amazonaws.com. [3.41.210.132])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm15991851cf.27.2026.12.19.05.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:46:54 -0800 (PST)
Message-ID: <6b268ace.a9a8a742.c8620.5f19@mx.google.com>
Date: Sat, 19 Dec 2026 05:46:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2045585226188481191=="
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
Subject: RE: [RFC,BlueZ,v4] profiles/audio: Request the ASHA interval on the active LE link
In-Reply-To: <20261219072337.459312-1-cochcoder@proton.me>
References: <20261219072337.459312-1-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2045585226188481191==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248713/

---Test result---

Test Summary:
CheckPatch                    PASS      0.93 seconds
GitLint                       PASS      0.95 seconds
BuildEll                      PASS      13.70 seconds
BluezMake                     PASS      208.18 seconds
MakeCheck                     PASS      12.72 seconds
MakeDistcheck                 PASS      105.13 seconds
CheckValgrind                 PASS      248.06 seconds
CheckSmatch                   PASS      185.00 seconds
bluezmakeextell               PASS      67.16 seconds
TestFunctional                FAIL      1471.43 seconds
IncrementalBuild              PASS      214.78 seconds
ScanBuild                     PASS      716.48 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_transport_acquire[hosts16-vm2]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3078

---
Regards,
Linux Bluetooth


--===============2045585226188481191==--
