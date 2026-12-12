Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068098;
	b=gviacFcYknqgvCuBeg4fGlOyg7ctWhVaW9gMnet0p8HXMkkFZiQe9URC+PruQzwPYMVf
	 BpysefgnvVQYnu/uPrE29XmBEoIwG/AP2DFktTBFGp7ZYdIjrJF2no1D45HVibB9q0AIV
	 awxIMKpGydzZ7vGrflIkdn9L9lWSABwibnjYIZwp81LwAmoNwFZDVnHKBXdpCXQaLVcya
	 KrktLn3I6RGdPlPm0K+WSCn3jpA9Wj9JZjxEXx6JS/gp5W5kgxysl2BYxUXvaiNTW47kk
	 JrWZNv8peKSBk3yq2/seJoPZjqvo541JlHnBV7QUmHMiOvh0qVpgHms5j7r83DIUrjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=DNu72Iu+bGaA+L8aP61Fr1wc3OM0UVvUVJAyTXigHIY=;
	b=ZYQYfnUf3IxeoBk9Bf7T3QA9Wm3+aNaWJMXjDWWPee6apB+aNdtUX42uGQTGLSBJhiiU
	 qt2UmgHF0/+EyMP4Oi8DH6ZRf9tfD/PVBXn1HKB4H3uncekMvDTMdGPzie0uzSCRtvkpH
	 UP8VQvvOEr7Hj1oAvX7fJJrkXxPZ1K4Golusm189tuScponWaDVNnT8hDOUVFfU52QUkK
	 c72eePSSwgcEBhTuVIJYzA+S8jE7JqdLgJtFbucwNGCKuE4ukV15kulEIP9wINXvqRrwA
	 zw72gkpKc7lW933Z6wOouuDmj1E6XtYPybQtdXeV2i7fLSlqaMoQrzWg32LTt8y3l+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f5/sJJnB";
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D5F606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 09:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5/sJJnB
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-923b32790c6so19350756d6.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 01:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797068097; x=1797672897; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DNu72Iu+bGaA+L8aP61Fr1wc3OM0UVvUVJAyTXigHIY=;
        b=f5/sJJnB+lYkAwZQlBvWrVJYIgm++Ipx2LyNkmD6hhTV1rCX8AjT3pE9iSn6/y3wWe
         O5hSo5FO7bPJWtUP3/tDSBihMSgB1RYac9eUV3cISWLKkJZ+DqqRPAxu5mrg6jr3RxUX
         kfrGjjJPeeXvvK6zn6x22+nWGzdMW5UMKKiaBSYkDlgMGuuDiRdoc3GFf7dU46Otpu+9
         mLwmxeE3/eLfi3Zfm8Gu4XkCkyMIvoGgEO3FlZ3wAS/ZSbNNoiy3ej/QGEMYwN+jqEE/
         1NEaJUmZCEkp5rHnPP43uBNl9Q9YXPbb4DvSKu9Ur/NUixcVguYarWqkxGHVAVQLjYdi
         WGyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068097; x=1797672897;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DNu72Iu+bGaA+L8aP61Fr1wc3OM0UVvUVJAyTXigHIY=;
        b=u4HUvTdJe0TIkDffGKsqPDMAIT5I+jWQnxXcpjvzXB4XDzzEgLec3ycljprDRx9301
         RBtgPxUjr2fU8U5K7x4xlZJOfklpjDabas8GOiTxx/ooKUFazUaNV08TF1VyQOFKsC4W
         DIoTL/FKmY9ZwnEbMUMvlXnFC4vb71j45nduKE6b1M3RH3y+qnwSWioxlOUy8MUQ/SvZ
         +MMmskofjonpuTaal8mw1NcZXWbKdlKx3Nd0FlFT1ddlRs9GO9ALgdT8HV01BaXoJbUi
         FKYlZyYyLYQfCTxBeUP3G0Pgr2hhRjI+MgRtNQYp8cy/AMWYwiT4PWQVarNnUqWJyjv/
         +jdg==
X-Gm-Message-State: AB4q+uHvzPIUdkUWI5FecQ6+8KQ59NJcj/qojjlMDop+ZXYX6d0zZD6i
	z5Ph7yt+VarYDVbH73ZL8VjR1yS5t8uFxj0AGlR5hoN/nt1ksDcf3lDnJ49ea3Hu
X-Gm-Gg: AZFdTZfZ/+s//F2EOTTAZ6f1rm2Yy47MH5SigOI4l2RPiQNkDjwEj87AOHb82OPdkDB
	yJIs5uwb9dEAV1uJaYUpJ+UAazwR1H/eICx3mNhrhYq0t6y4nUHHbGuHlim9xnf1szxOb/yMxz+
	+0VJMU2P6kIV7A8bTwj4Oav6YLrTP0NaP6l3VN6utuPUy9mbr+1jpHC3x/uxaA4/W39pHAAYNGd
	eD1t7hlSbRXYnBQCF+FNfYfC4AzhaErqfpzHgCqA66ckJmsYI+VzLrXfqeDoVMCbiEpPXnA55/E
	h5DKoK42J/vg+WoEga60w5d0pE729V0QdXi3aADfBKKz+4Erk/FbWXv5BD0uSjlzFbLYoCji+s4
	6V+WEI2fV0Tne/0ec7+QD8GJ8tpY+27wtre5FI6w6te6Yq9eeqxl4Pan/UxhMOyqQkRGCvdKfj1
	P86QMANVNBxQPApomH0mCJFM6M/1uBRrk84SQhSvdJm02YXssVbmX0aKzPEueDHP9FnEOPhF0YA
	ILFRsXyNEzEORxRIQneCyVlES4I5r7SbSR3g393EzSnGA5TMBe5pl67XrtPnPY=
X-Received: by 2002:a05:6214:8618:b0:921:f099:cc93 with SMTP id 6a1803df08f44-923f5e1ba72mr22894986d6.35.1797068097009;
        Sat, 12 Dec 2026 01:34:57 -0800 (PST)
Received: from [172.17.0.2] ([172.190.85.18])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3e8f3d8sm41509816d6.12.2026.12.12.01.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:34:56 -0800 (PST)
Message-ID: <6b1d1540.140a8b06.2d9a6d.0d7b@mx.google.com>
Date: Sat, 12 Dec 2026 01:34:56 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2266406834633898274=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Auto-accept pairing of coordinated set members
In-Reply-To: <20261211163922.4146035-2-luiz.dentz@gmail.com>
References: <20261211163922.4146035-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2266406834633898274==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240218/

---Test result---

Test Summary:
CheckPatch                    PASS      1.02 seconds
GitLint                       PASS      0.69 seconds
BuildEll                      PASS      20.83 seconds
BluezMake                     PASS      322.15 seconds
MakeCheck                     PASS      14.60 seconds
MakeDistcheck                 PASS      150.32 seconds
CheckValgrind                 PASS      366.65 seconds
CheckSmatch                   WARNING   324.36 seconds
bluezmakeextell               PASS      103.59 seconds
TestFunctional                PASS      1312.66 seconds
IncrementalBuild              PASS      321.13 seconds
ScanBuild                     PASS      1228.33 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/main.c: note: in included file (through src/device.h):


https://github.com/bluez/bluez/pull/3034

---
Regards,
Linux Bluetooth


--===============2266406834633898274==--
