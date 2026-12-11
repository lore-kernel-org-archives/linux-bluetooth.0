Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010728;
	b=odI+xvz2oCmlfpk7iAAR2Gud3g/awz4kTM1YACF9ekP6P6dCgKAReefsL0J6LnOJoZIk
	 62+POhBsu075/5MH567xjirtS6AiugMcjK3BwjKVyX7dbs9lbk91I8ByTrTMtEKucEq7N
	 249ZfF/Xhoqf6uXKUw9iEXWwqTTNyIX4PHdOQBNB+kzRDw82OQIppIFOqyLqEQIPgGSIZ
	 wIQxvYstPnbQxJNhGPLzVruaySdbZ67D5FldIfNcjC/RUENaCXVArcNd8NkZ+Ar+cl9KN
	 0LlmXGDqy0GdJcnXUGHio23w07zdGJYQGknJIpv1Z0hKg39AZRpqoL0QOLjw1ND+5sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=cZLE3UBuRZmxz3tVepqJ73DWyAdOVSFwLbQjeVLILCc=;
	b=1NY1DXgDt4C249/7OTOV5Yi+UiXoLHcTz5I5Ud3n4elj1eK1voUXXb7rL39a8nog8Vqv
	 +8P2+PT8Sahc9IIK+Ik3sqjbQfHUwgDg9bFGumkpK7W523hPXRyxTlc5NjdvsGWRFRDFd
	 7QUn7zrwEiXxzHzdetOh8VGxcfeTCQOJtvCcwUMbYKKhr6ngHnAxa9lzhbpoJG8GGmk7N
	 +wCXod8MbTTKa0pmoZ0D8NjVY1b6r0xQOj5zTj6J+SjA33mTC/GFNuNNPQOX0xM8UinLZ
	 lWI5/6e1InlH+4O4fi/DM7iDwgusfzhhhgjobko6hJOZDnYR89h5Tik37qIvlLP2evQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTqxeRXg;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A06606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 17:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTqxeRXg
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94960131b30so111982685a.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010727; x=1797615527; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cZLE3UBuRZmxz3tVepqJ73DWyAdOVSFwLbQjeVLILCc=;
        b=RTqxeRXgHwSPBpbf3sNgOI2+PH9osS3l8DiN67jQTxYrY8sDeXZCjBEuaqE2yF6LkC
         cy0pgvb17LlSE0bkYGBe0VdkPgfbWHoFkHhY3BK4AlUlnplrg1WEZIMEx6KHWJ/80w+e
         9+M+imI3lMZituqOleeqykS10APVFMOqbdqTWstjzTboVzQJuKWHEOnWkzgFPdtppRDP
         9hcnn1upQgCyjugW+1el/GBj00msKcJmOSo5svQseXERUYMab9lm+y2ULx+13tfL4kJf
         EM8b7s4yj0xD4pB8Gq8iathah/XW4IYXwzGpAvnWhZRX1dlFZDu1r07e+WR6hxj/ZTu4
         +DBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010727; x=1797615527;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cZLE3UBuRZmxz3tVepqJ73DWyAdOVSFwLbQjeVLILCc=;
        b=H2RFmdMIAEO42qBjktqdbHjo0KSsFNpyQGr0twqNpya9p80BXynbIZu1cveUU4Az89
         HiW6XyqKtp9bzq99QlEQrLERhaOu/tAhzoZ8cBlB8bMEpZxsjL5yFMKiAyFpvgSbGV4a
         /UsgZ+sVBQ0HdjUCREn9RlqBOStZKKnm0XKwOYoxpiz5FEBIufEXw4WOfDLw2UWQy0GA
         QoKW5SVn0yzgvFhHTMvngAWO4lb6zkI/hzZ8f2u/Yo++na2re1N3Sl7qSN3Yze8XndTH
         HJnGPTp6fKZwE324cKRQIRVoOlyCKs03zG1yb6mrHQg7KxAtbrAEnlQBGFd+C4KPhrnm
         0jWw==
X-Gm-Message-State: APuU4Z/b1YwKK90FJf/KAzTBtlttp8zJBewM3L3jkLXPJn+k1hBwBZOn
	Zwau8pPmsXpYTVoHVRIwgKte5jrHTeN9mWj+vb3R2mVw0jzpy9QDDtvulYQgzaWFUiI=
X-Gm-Gg: AZFdTZcpHkbq7heqe2IgDQrOnX/v0hQ3KHPPR48Fw/RmnaUB+ktkfv1/2/w12uEQFUu
	J09zg0/XGlHIHUZITUggXmP/VmIbbLdLYouuS5h4qbu8KubEbs18jmBHqLoojyBmSOp8zmg8QzL
	76do8DPVjMUWP545eXPcLArsi92V10Un5JJOMpYZ7SRCAkFj0in3eF45VhKsioedsYuaRNPv8E/
	dB12hxCWQTo1VaKyDb1uZcYK+4zr6ZwbB86vAjU3vpLki8CTDfdjtxoASRufWVQZuo69G4FDVYq
	wADnUvFlZI3F+sTq1iXqCPRvIxqmPUaRulf6Fh9H8udySZjPhu6fCzLKWl5ZPL+ZBlk0bYpchHT
	cE3c6QW71Y94rktgoIL6eusSOV2LYzEWklel3prqVmzmjdqY/No+kMVI8DK0tI5SQjjIxuCWrFn
	Vl/BSL4WKxn3PyXVIJuRsrXfQf0I21upXXtsKdU2k1Y5PAO4+DIktfnmlKeOdJ9AWNa9/ECXSxX
	/K+FUIEKPsgi0fSZqpvnDw/go8uPVNOU776qCPXYjLOlGVgRh2ODJ1P5RMC3nrG
X-Received: by 2002:a05:620a:f06:b0:93e:c12c:f137 with SMTP id af79cd13be357-94ae6f41d0emr504515385a.82.1797010727475;
        Fri, 11 Dec 2026 09:38:47 -0800 (PST)
Received: from [172.17.0.2] ([135.237.165.28])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c15f4asm286244285a.25.2026.12.11.09.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:38:46 -0800 (PST)
Message-ID: <6b1c3526.967958c3.25679c.50b7@mx.google.com>
Date: Fri, 11 Dec 2026 09:38:46 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5083191188481367322=="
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
Subject: RE: [RFC,BlueZ] profiles/audio: Request ASHA connection parameters at attach
In-Reply-To: <20261211062837.22768-1-cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5083191188481367322==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239448/

---Test result---

Test Summary:
CheckPatch                    PASS      0.49 seconds
GitLint                       PASS      0.33 seconds
BuildEll                      PASS      20.70 seconds
BluezMake                     PASS      320.04 seconds
MakeCheck                     PASS      3.02 seconds
MakeDistcheck                 PASS      154.33 seconds
CheckValgrind                 PASS      165.91 seconds
CheckSmatch                   PASS      327.22 seconds
bluezmakeextell               PASS      103.79 seconds
TestFunctional                PASS      1260.78 seconds
IncrementalBuild              PASS      325.73 seconds
ScanBuild                     PASS      1244.65 seconds



https://github.com/bluez/bluez/pull/3029

---
Regards,
Linux Bluetooth


--===============5083191188481367322==--
