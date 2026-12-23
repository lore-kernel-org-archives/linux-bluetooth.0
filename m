Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047956;
	b=mcxL1d/P0Pe57gDsfoqWIQiOA6MViNnP6CKO/ZuqKV38tNP05ulZeUeXxMRwIgELQpA9
	 BD+xnNeKiqFBzeWD91lRy7GEs3ThOgyJIoqDTvJJF+Cai6Q746qpxSTgxQ1Q93yT2vA30
	 XQaO2LglLgwP8cLH/dAjv9lkBRIKomwqrnyDImpOdhHxLrbznWIcwD23vBAT9GzapYSzp
	 +bDZav1dqCz3KjYjLSPUsU1J0UgJXaDH2bgHcL5GeLMjOoTcsUZ0nmhk840fetNqETqKW
	 vMyLf84O5NE1s1hWRw3UgeKFVz2yHS9tZ3jvO/M1g8I5gZ4A6Kq8nAir/XzTrqEE2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ECfnNri90SBCBWEffehEtKqh+cEslpBhN1X2IDRGtKU=;
	b=Brs4jMsEHJ4ngFMj8tZtaIBK2kDKUkzNsuTu8X/9+uVltIG+swOTl8DQEY3yGN9upK3g
	 KtEmVW+dPXZVQrxIS/uhULwJlZAqaJ7GoOnBol6uIfvfn4U7CPR+hXq4GO1O4HP6XUKUo
	 yv0qZ8aNDZ+n8nws915ak8Jf8UPS4IQVF7XV+h9VxbUit/q1jYGJCOUhqU1OfXyqc18dF
	 b8rEU33lU77mwkQ21dNcb4k1wpke231A4C+ahqWOzhqgbAUaUXKoe+E4LU/sCezUjKcKh
	 QFcG9CVMomRq5QkctWX5v1ngIe/7Ziy6vZ/srTZ8UenaTo0njhW1nPLV83tvsalKJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tw03wVoT;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDFA606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 17:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tw03wVoT
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9264e81898bso15918656d6.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047955; x=1798652755; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ECfnNri90SBCBWEffehEtKqh+cEslpBhN1X2IDRGtKU=;
        b=tw03wVoTe7/l19LbciFKlD0IJXSv34QoOMThTUGL5iu2+IM9huQrRooMYjbjZ9O6xI
         EGbAhYs08W2LLVXGrG3C4m38ab+/aJAuEsV6QVRJQC6xcnEl7cblbqMEN0VKQ/1c7DjD
         Tbu4cw0qW60YjfqqGBbJkdYtwsTgteu5ATPA3FYCugP5NQlkR/fI6rukdBx9ukAQOd/i
         j0+AGfz3FWL7oLs5JSNVFz9Dmwela6HiM6eU0/KukJNCUxsklvnPHhEvPXnh1zwXHSR2
         aRI+E3tgQ/pNHyOQR8L4JaSPXUZSdEQonVmTVUH+Q+z02mc/p8nvhi8S7AjyHnNN+AXa
         T8fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047955; x=1798652755;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ECfnNri90SBCBWEffehEtKqh+cEslpBhN1X2IDRGtKU=;
        b=ZDektz19BtewTteOlQOGXWfd8GN0rTF3c/g+39FP9efQI50lryPtNcAZbC+pWG1yLI
         E053wgNMA5Uu+EdKLj9hTnWyesaeuglrtaZ99Im3068wKRcNs/Yeiri4hfx4hnyT4q2b
         FDCpZjqim0HR61kAwTax6juGhy92pnwIusKkX5Kn43f0tfGRBTwigTp/++phelN3mh6z
         3hKiGw0eH85plNCwvDU4YwQfrQyKVn9FHwQr40r6TfBNeumrP3X1YP2IFUrTSZIYgQ2G
         cdkSDo7DAzC6G4gnwAAIx9OBRO4Syf/K/kgQgV7lUzFrk4TZu1GnvFiT/CPDgUNzUDKx
         6jYg==
X-Gm-Message-State: AB4q+uHP5LMcWXMduA228vWviTixD/lxUhewLR3t6JMFF9rX6W82r03e
	3nBYU7OFzVl0xPxzWWjL6QBdtQcmdmzQUOnK1SlrGuYtVtFHRNtJRcsSK1AErg==
X-Gm-Gg: AZFdTZcgL/YnN426+LfQJO2fvvZC/TGtqwm0QeZ4G1xLgz+E+cGFHnAPrIzrAF8RzaL
	R02uVOLbH9jfkCubYjgdRM0v1ERpXgGXder3ZzFXZrqLAS611DvtkcPjACxek+g3NEUydrzZcAZ
	6GV+m9ppJz9TwhbG0V8qZRPgOduIq5PJo7XMZoDAjZ8arMk9AjGCUdErSFUJuzE7DDq5+KV8hFz
	mwz0E2JgsnBpAVYOCa/8uvwWTnyE6SY0ymh0Rny2ifBV2zpsWNinsX0mrUFskxhoubgHYmPl3t7
	NC2vOXqFQ2SmxaaBMogIGctqQwBgQdoZHtOMhIfeknlKaKsP0e3SxMFJ4OcXZTeJ6Er3v8brbsr
	kQQcgSlSCR1NIXUnQRmJJN0gH4uG77Hu9waW9/UgTWiGSjP7FWczOCi3x+XMtqh6zTJJ90edzhu
	P8ihydH52naHNjWFwnsdHkFX20GXYF3erVtEST74c2PvE87Z/Mmp/2VRIHjRAVue30CHQhv6USo
	syj+B6+NbXBvF5rvHT1seeCs3SKtTYaVloigBcqjYru2XhsCBKjbek72qetTkjKQBK46I42sGSD
	TE/gtVdySJo=
X-Received: by 2002:a05:622a:5cc:b0:560:48fd:ac67 with SMTP id d75a77b69052e-5608f514475mr112837661cf.76.1798047954624;
        Wed, 23 Dec 2026 09:45:54 -0800 (PST)
Received: from [172.17.0.2] ([68.220.157.198])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm115467406d6.8.2026.12.23.09.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:45:54 -0800 (PST)
Message-ID: <6b2c08d2.50c87877.736f2.aed6@mx.google.com>
Date: Wed, 23 Dec 2026 09:45:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4485290785154854601=="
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
To: linux-bluetooth@vger.kernel.org, david@larochette.me
Subject: RE: [BlueZ] obexd: Add ErrorCode and ErrorMessage to Transfer1
In-Reply-To: <20261223152040.2451485-1-david@larochette.me>
References: <20261223152040.2451485-1-david@larochette.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4485290785154854601==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252396/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.58 seconds
GitLint                       FAIL      0.33 seconds
BuildEll                      PASS      16.19 seconds
BluezMake                     PASS      237.24 seconds
MakeCheck                     PASS      13.71 seconds
MakeDistcheck                 PASS      122.53 seconds
CheckValgrind                 PASS      291.79 seconds
CheckSmatch                   PASS      240.62 seconds
bluezmakeextell               PASS      78.10 seconds
TestFunctional                PASS      1609.61 seconds
IncrementalBuild              PASS      237.25 seconds
ScanBuild                     PASS      885.55 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[BlueZ] obexd: Add ErrorCode and ErrorMessage to Transfer1
WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#96: 
When a transfer fails, org.bluez.obex.Transfer1 only goes to Status "error":

WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
#106: 
Co-Authored-By: Claude <noreply@anthropic.com>

WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
#106: 
Co-Authored-By: Claude <noreply@anthropic.com>

WARNING:BLOCK_COMMENT_STYLE: Block comments use a trailing */ on a separate line
#246: FILE: obexd/client/transfer.c:721:
+		 * that sees "error" can read it at once. */

/home/runner/work/bluez/bluez/src/patch/15122785.patch total: 0 errors, 4 warnings, 119 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15122785.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ] obexd: Add ErrorCode and ErrorMessage to Transfer1

23: B1 Line exceeds max length (81>80): "it failed: the only trace of the reason is the obexd log, since Transfer1 exposes"


https://github.com/bluez/bluez/pull/3091

---
Regards,
Linux Bluetooth


--===============4485290785154854601==--
